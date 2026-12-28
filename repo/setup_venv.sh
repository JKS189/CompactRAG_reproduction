#!/bin/bash
# Ubuntu setup: venv + dependencies + spaCy model + embedding/reader models.
# Usage: bash setup_venv.sh
set -e
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
python -m spacy download en_core_web_sm
python -c "import nltk; nltk.download('punkt'); nltk.download('punkt_tab')"

# Model folders expected by the code (see paths in src/ and train/).
mkdir -p models/facebook models/FacebookAI models/google models/meta-llama
huggingface-cli download facebook/contriever --local-dir models/facebook/contriever
huggingface-cli download FacebookAI/roberta-base --local-dir models/FacebookAI/roberta-base
huggingface-cli download google/flan-t5-small --local-dir models/google/flan-t5-small
echo "Done. Llama weights are gated: run 'huggingface-cli login' then download into models/meta-llama/ and set MODEL_PATH in start_vllm_server.sh."
