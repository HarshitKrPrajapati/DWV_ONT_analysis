#!/bin/bash

#SBATCH --job-name=P10_trizol
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=5000
#SBATCH --time=150:00:00
#SBATCH --qos=standard
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1

module add Guppy/6.4.6
module swap CUDA/11.7.0 CUDA/12.0.0
cd /scratch/hp3508fu/Passage_10_trizol/
guppy_basecaller --input_path /scratch/hp3508fu/Passage_10_trizol/P_10_all/20240404_2306_MN39055_FAX78390_51d2745a/fast5/ --recursive --save_path //scratch/hp3508fu/Passage_10_trizol/SUP_basecalling/ --config /scratch/hp3508fu/softwares/dna_r9.4.1_450bps_sup.cfg --device 'auto' --num_callers 4 --compress_fastq
