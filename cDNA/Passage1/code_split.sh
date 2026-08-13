#!/bin/bash

#SBATCH --job-name=cigar_split
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=1000
#SBATCH --time=15:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger

module add SAMtools/1.16.1-GCC-11.3.0
module add GCC/11.3.0

cp /scratch/hp3508fu/Passage_1_trizol/code_split.cpp /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/

cd /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/

for ((j=1; j<16; j++))
do
if (($j<10))
then
BC="0$j"
Z="_prchp_Ref_P.sam"
filenm="$BC$Z"
folder="barcode$BC"
else
BC="$j"
Z="_prchp_Ref_P.sam"
filenm="$BC$Z"
folder="barcode$BC"
fi

echo $folder"/"$filenm

cp code_split.cpp $folder/
mv $folder/$BC"_prchp_Ref_P_map.fastq" $folder/prchp_Ref_P_map.fastq

samtools view $folder/$filenm | cut -f 1 > $folder/IDs.txt
samtools view $folder/$filenm | cut -f 2 > $folder/Flag.txt
samtools view $folder/$filenm | cut -f 6 > $folder/Cigar.txt

cd $folder/

sed -i -e 's/^/@/' IDs.txt

g++ -std=c++11 code_split.cpp
./a.out

cd ..


done