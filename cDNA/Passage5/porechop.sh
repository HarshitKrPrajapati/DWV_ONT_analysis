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


module add Python/3.10.8-GCCcore-12.2.0

cd /scratch/hp3508fu/Passage_5_trizol/SUP_basecalling/pass/Demultiplexed/

porechop -i barcode01_abv_500bp.fastq -o barcode01_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode02_abv_500bp.fastq -o barcode02_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode03_abv_500bp.fastq -o barcode03_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode04_abv_500bp.fastq -o barcode04_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode05_abv_500bp.fastq -o barcode05_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode06_abv_500bp.fastq -o barcode06_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode07_abv_500bp.fastq -o barcode07_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode08_abv_500bp.fastq -o barcode08_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode09_abv_500bp.fastq -o barcode09_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode10_abv_500bp.fastq -o barcode10_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode11_abv_500bp.fastq -o barcode11_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode12_abv_500bp.fastq -o barcode12_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode13_abv_500bp.fastq -o barcode13_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode14_abv_500bp.fastq -o barcode14_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode15_abv_500bp.fastq -o barcode15_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode16_abv_500bp.fastq -o barcode16_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode17_abv_500bp.fastq -o barcode17_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25
porechop -i barcode18_abv_500bp.fastq -o barcode18_abv_500bp_split.fastq --format fastq -t 16 --end_size 500 --end_threshold 95  --adapter_threshold 95 --middle_threshold 95 --min_split_read_size 200  --extra_middle_trim_good_side 25

