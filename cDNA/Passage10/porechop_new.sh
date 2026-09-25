#!/bin/bash

#SBATCH --job-name=porechop
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem-per-cpu=1000
#SBATCH --time=12:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger


module purge
module add Python/3.10.8-GCCcore-12.2.0

cd /scratch/hp3508fu/Porechop

for ((j=1; j<19; j++))
do
	if (($j<10))
	then
		BC="0$j"
		folder="barcode$BC"
	else
		BC="$j"
		folder="barcode$BC"
	fi

./porechop-runner.py -i /scratch/hp3508fu/Passage_10_trizol/SUP_basecalling/pass/Demultiplexed/$folder".fastq" -o /scratch/hp3508fu/Passage_10_trizol/SUP_basecalling/pass/Demultiplexed/$folder"_prchp.fastq" --format fastq -t 16 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200

done