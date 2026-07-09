#!/bin/bash

#SBATCH --job-name=porechop
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem-per-cpu=1000
#SBATCH --time=10:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger


module purge
module add Python/3.10.8-GCCcore-12.2.0

cd /scratch/hp3508fu/Porechop

./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode01.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode01_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode02.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode02_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode03.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode03_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode04.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode04_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode05.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode05_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode06.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode06_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode07.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode07_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode08.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode08_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode09.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode09_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode10.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode10_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode11.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode11_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode12.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode12_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode13.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode13_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode14.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode14_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
./porechop-runner.py -i /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode15.fastq -o /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/barcode15_prchp.fastq --format fastq -t 8 --end_size 500 --end_threshold 90  --adapter_threshold 90 --middle_threshold 90 --min_split_read_size 200
