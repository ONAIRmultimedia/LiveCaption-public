# Modelo de transcripción en gallego

Archivo: `ggml-gl-mozilla-turbo-q8_0.bin` (874 188 075 bytes)
SHA-256: `d9443de780aea4283a4bd15e22b77487468deaa97135f2622f43ff83b99e6067`

## Origen
- Modelo original: [mozilla-ai/whisper-large-v3-turbo-gl](https://huggingface.co/mozilla-ai/whisper-large-v3-turbo-gl), de Mozilla.ai, con licencia Apache-2.0.
- Ajustado a partir de [openai/whisper-large-v3-turbo](https://huggingface.co/openai/whisper-large-v3-turbo) con las grabaciones en gallego de `mozilla-foundation/common_voice_17_0`.

## Cambios respecto al original
- Convertido al formato ggml de [whisper.cpp](https://github.com/ggml-org/whisper.cpp) (versión `c331e9ca30b539cb5104150cabd654b6d6cd011c`).
- Cuantizado a q8_0.
- Los pesos no se han reentrenado ni modificado de otra forma.

## Licencia
Apache License 2.0. El texto completo está en el archivo `LICENSE` de esta carpeta.
