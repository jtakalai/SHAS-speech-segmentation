#!/bin/sh

mkdir -p ~/ai/nlp-lab/work
python src/supervised_hybrid/segment.py \
  -wavs ~/ai/nlp-lab/audio -ckpt shas_en.pt \
  -yaml ~/ai/nlp-lab/work/segmentation.yaml -max 16
head -5 ~/ai/nlp-lab/work/segmentation.yaml
