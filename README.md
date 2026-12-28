# CompactRAG – Reproduction

Reproduction of the paper **"CompactRAG: Reducing LLM Calls and Token Overhead in Multi-Hop Question Answering"** (Yang et al., WWW '26, [arXiv:2602.05728](https://arxiv.org/abs/2602.05728)).

## Contents

- `2602.05728v1.pdf` – the paper.
- `repo/` – a copy of the authors' official implementation, with two additions of ours:
  - `requirements.txt`: the original pinned dependencies plus `spacy`, `rouge-score`, `nltk` and `matplotlib`, which the code imports but the original file omits.
  - `setup_venv.sh`: creates a virtualenv on Ubuntu, installs the dependencies and downloads the spaCy, NLTK and Hugging Face models the code expects.

## Original code

The code in `repo/` comes from the authors' repository, released under the MIT License (see `repo/LICENSE`):

**https://github.com/How-Young-X/CompactRAG**

All credit for the implementation belongs to the paper's authors.

## Running on Ubuntu

```bash
cd repo
bash setup_venv.sh
source venv/bin/activate
```

Then follow `repo/README.md` for the vLLM server, the extractor and rewriter training, index building and evaluation.
