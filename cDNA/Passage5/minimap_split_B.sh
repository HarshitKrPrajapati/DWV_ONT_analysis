#!/bin/bash

#SBATCH --job-name=minimp_am_B
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=1000
#SBATCH --time=06:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger

module add minimap2
module add SAMtools/1.16.1-GCC-11.3.0

cd /scratch/hp3508fu/Passage_5_trizol/SUP_basecalling/pass/Demultiplexed/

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

echo $folder

minimap2 -a -t 4 /scratch/hp3508fu/Passage_5_trizol/Ref_parent.mmi barcode$BC/prchp_Ref_P_map_split.fastq > barcode$BC/prchp_Ref_P_map_split.sam
samtools view -b -f 4 barcode$BC/prchp_Ref_P_map_split.sam > barcode$BC/prchp_Ref_P_map_split_un.bam
samtools fastq barcode$BC/prchp_Ref_P_map_split_un.bam > barcode$BC/prchp_Ref_P_map_split_un.fastq
samtools view -b -F 4 barcode$BC/prchp_Ref_P_map_split.sam > barcode$BC/prchp_Ref_P_map_split_map.bam
samtools fastq barcode$BC/prchp_Ref_P_map_split_map.bam > barcode$BC/prchp_Ref_P_map_split_map.fastq

done