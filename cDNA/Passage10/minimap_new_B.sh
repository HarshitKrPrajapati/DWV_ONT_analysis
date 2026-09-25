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

cd /scratch/hp3508fu/Passage_10_trizol/SUP_basecalling/pass/Demultiplexed/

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


minimap2 -a -t 4 /scratch/hp3508fu/Passage_10_trizol/Ref_parent.mmi $folder/$BC"_prchp_am_un.fastq" > $folder/$BC"_prchp_Ref_P.sam"
samtools view -b -f 4 $folder/$BC"_prchp_Ref_P.sam" > $folder/$BC"_prchp_Ref_P_un.bam"
samtools fastq $folder/$BC"_prchp_Ref_P_un.bam" > $folder/$BC"_prchp_Ref_P_un.fastq"
samtools view -b -F 4 $folder/$BC"_prchp_Ref_P.sam" > $folder/$BC"_prchp_Ref_P_map.bam"
samtools fastq $folder/$BC"_prchp_Ref_P_map.bam" > $folder/$BC"_prchp_Ref_P_map.fastq"

done