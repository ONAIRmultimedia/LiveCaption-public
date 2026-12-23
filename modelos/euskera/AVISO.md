# Modelo de transcripción en euskera

Archivo: `ggml-large-v3-eu-q8_0.bin` (1 656 538 283 bytes)
SHA-256: `56e1b4c6e076e188824d2c4b404f4a537bfe0de4c57468108f8e4c927c7e08c9`

## Origen
- Modelo original: [xezpeleta/whisper-large-v3-eu](https://huggingface.co/xezpeleta/whisper-large-v3-eu), de Xabier Ezpeleta, con licencia Apache-2.0.
- Ajustado a partir de [openai/whisper-large-v3](https://huggingface.co/openai/whisper-large-v3) con el corpus `asierhv/composite_corpus_eu_v2.1`.

## Cambios respecto al original
- Convertido al formato ggml de [whisper.cpp](https://github.com/ggml-org/whisper.cpp) (versión `c331e9ca30b539cb5104150cabd654b6d6cd011c`).
- Cuantizado a q8_0.
- Los pesos no se han reentrenado ni modificado de otra forma.

## Licencia
Apache License 2.0. El texto completo está en el archivo `LICENSE` de esta carpeta.
