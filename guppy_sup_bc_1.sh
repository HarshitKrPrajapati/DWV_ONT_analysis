#!/bin/bash

#SBATCH --job-name=P1_trizol
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=5000
#SBATCH --time=90:00:00
#SBATCH --qos=standard
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1

module add Guppy/6.4.6
module add CUDA
cd /scratch/hp3508fu/Passage_1_trizol/P1_all/20231221_0812_MN39055_FAX18215_97e6db40/fast5/
guppy_basecaller --input_path /scratch/hp3508fu/Passage_1_trizol/P1_all/20231221_0812_MN39055_FAX18215_97e6db40/fast5/ --recursive --save_path /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/ --config /scratch/hp3508fu/softwares/dna_r9.4.1_450bps_sup.cfg --device 'auto' --num_callers 4 --compress_fastq
