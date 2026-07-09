#!/bin/bash

#SBATCH --job-name=remove
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=500
#SBATCH --time=01:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger

cd /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/

for ((j=1; j<16; j++))
do
if (($j<10))
then
BC="0$j"
else
BC="$j"
fi

folder="barcode$BC"

cd $folder

for filename in prchp*
do
mv $filename $BC"_"${filename}
echo $filename
done

cd ..

done