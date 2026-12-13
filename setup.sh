#!/bin/bash

step="${1:-all}"

if [[ "$step" != "all" ]] && [[ ! "$step" =~ ^[1-8]$ ]]; then
    echo "Usage: $0 [step_number|all] (step_number: 1-8)" >&2
    exit 1
fi

run_step() {
    [[ "$step" == "all" || "$step" == "$1" ]]
}

if run_step 1; then
uv python install 3.9
rm -rf .venv
uv venv --python 3.9 --seed .venv
source .venv/bin/activate
python --version      # 3.9.x
fi

if run_step 2; then
pip install torch torchaudio transformers pyyaml tqdm numpy pandas soundfile gdown scikit-learn
gdown 1KuyVwC4NuEgaC_fyjctTctcG4eibyLJA -O shas_en.pt
fi
