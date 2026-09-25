#!/bin/bash

#SBATCH --job-name=demultiplex
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=400
#SBATCH --time=06:00:00
#SBATCH --qos=standard
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1

module add Guppy/6.1.2
module add CUDA
cd /scratch/hp3508fu/Passage_10_trizol/
guppy_barcoder --input_path /scratch/hp3508fu/Passage_10_trizol/SUP_basecalling/pass/ --recursive --save_path /scratch/hp3508fu/Passage_10_trizol/SUP_basecalling/pass/Demultiplexed/ --barcode_kits "SQK-PCB111-24" --detect_adapter --detect_barcodes --detect_mid_strand_barcodes --detect_mid_strand_adapter --trim_adapters --trim_barcodes --device 'auto' --num_barcoding_threads 4 --compress_fastq