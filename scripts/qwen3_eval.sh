#!/bin/bash
#SBATCH --job-name=qwen3eval
#SBATCH --output=logs/qwen3eval-%j.txt
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=75GB
#SBATCH --gres=gpu:1
#SBATCH --time=24:00:00
cd /sorgin1/users/larana/multimodal/evaluation/VLMEvalKit

source ~/miniforge3/etc/profile.d/conda.sh
conda activate evaluation

python3 run.py --config scripts/qwen3_config2.json 
#python run.py --model /proiektuak/ilenia-scratch/models-instruct/multilingual-multimodal/Qwen3-VL-4B-Instruct.ekhi.eu.deepspeed --data MMBench_dev_en MMMU_Pro_V InfoVQA_TEST
