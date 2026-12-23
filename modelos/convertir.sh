#!/usr/bin/env bash
# Convierte un modelo de whisper publicado en Hugging Face al formato de whisper.cpp (ggml), cuantizado a q8_0.
# Uso: convertir.sh <repositorio de Hugging Face> <versión de whisper.cpp> <archivo de salida>
# Toni Escoda · ONAIR multimedia
set -euo pipefail
REPO_HF="$1"; WHISPER_CPP="$2"; SALIDA="$3"
T="${RUNNER_TEMP:-/tmp}/conv"; rm -rf "$T"; mkdir -p "$T" "$(dirname "$SALIDA")"
python3 -m pip install -q --upgrade pip
python3 -m pip install -q torch --index-url https://download.pytorch.org/whl/cpu
python3 -m pip install -q "transformers>=4.44" numpy safetensors "huggingface_hub>=0.24"
git init -q "$T/w" && git -C "$T/w" fetch -q --depth 1 https://github.com/ggml-org/whisper.cpp "$WHISPER_CPP" && git -C "$T/w" checkout -q FETCH_HEAD
git clone -q --depth 1 https://github.com/openai/whisper "$T/o"
python3 - "$REPO_HF" "$T/m" <<'PY'
import sys, os
from huggingface_hub import snapshot_download, hf_hub_download
repo, dest = sys.argv[1], sys.argv[2]
snapshot_download(repo, local_dir=dest, allow_patterns=["*.json", "*.safetensors", "*.bin", "*.txt"])
for f in ("vocab.json", "added_tokens.json"):          # el conversor los exige; si el modelo no los trae, valen los del modelo base
    if not os.path.exists(os.path.join(dest, f)):
        hf_hub_download("openai/whisper-large-v3", f, local_dir=dest)
PY
# El conversor carga el modelo entero en memoria: se carga ya en 16 bits para caber en la máquina de GitHub.
sed -i 's/WhisperForConditionalGeneration.from_pretrained(dir_model)/WhisperForConditionalGeneration.from_pretrained(dir_model, torch_dtype=torch.float16, low_cpu_mem_usage=True)/' "$T/w/models/convert-h5-to-ggml.py"
grep -q "torch_dtype=torch.float16" "$T/w/models/convert-h5-to-ggml.py"
mkdir -p "$T/g"
python3 "$T/w/models/convert-h5-to-ggml.py" "$T/m" "$T/o" "$T/g"
rm -rf "$T/m"
cmake -S "$T/w" -B "$T/w/build" -DCMAKE_BUILD_TYPE=Release >/dev/null
cmake --build "$T/w/build" -j 4 --config Release >/dev/null
Q="$(find "$T/w/build/bin" -name '*quantize*' -type f | head -1)"
"$Q" "$T/g/ggml-model.bin" "$SALIDA" q8_0 | tail -3
cd "$(dirname "$SALIDA")" && sha256sum "$(basename "$SALIDA")" | tee "$(basename "$SALIDA").sha256" && ls -la
