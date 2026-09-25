#!/bin/bash

#SBATCH --job-name=minimp_am
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=4000
#SBATCH --time=06:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger

module add minimap2
module add SAMtools/1.16.1-GCC-11.3.0
cd /scratch/hp3508fu/Passage_5_trizol/SUP_basecalling/pass/Demultiplexed/

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode01_abv_500bp_split.fastq > barcode01/01_500_am_split.sam
samtools view -b -f 4 barcode01/01_500_am_split.sam > barcode01/01_500_am_split_un.bam
samtools fastq barcode01/01_500_am_split_un.bam > barcode01/01_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode02_abv_500bp_split.fastq > barcode02/02_500_am_split.sam
samtools view -b -f 4 barcode02/02_500_am_split.sam > barcode02/02_500_am_split_un.bam
samtools fastq barcode02/02_500_am_split_un.bam > barcode02/02_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode03_abv_500bp_split.fastq > barcode03/03_500_am_split.sam
samtools view -b -f 4 barcode03/03_500_am_split.sam > barcode03/03_500_am_split_un.bam
samtools fastq barcode03/03_500_am_split_un.bam > barcode03/03_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode04_abv_500bp_split.fastq > barcode04/04_500_am_split.sam
samtools view -b -f 4 barcode04/04_500_am_split.sam > barcode04/04_500_am_split_un.bam
samtools fastq barcode04/04_500_am_split_un.bam > barcode04/04_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode05_abv_500bp_split.fastq > barcode05/05_500_am_split.sam
samtools view -b -f 4 barcode05/05_500_am_split.sam > barcode05/05_500_am_split_un.bam
samtools fastq barcode05/05_500_am_split_un.bam > barcode05/05_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode06_abv_500bp_split.fastq > barcode06/06_500_am_split.sam
samtools view -b -f 4 barcode06/06_500_am_split.sam > barcode06/06_500_am_split_un.bam
samtools fastq barcode06/06_500_am_split_un.bam > barcode06/06_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode07_abv_500bp_split.fastq > barcode07/07_500_am_split.sam
samtools view -b -f 4 barcode07/07_500_am_split.sam > barcode07/07_500_am_split_un.bam
samtools fastq barcode07/07_500_am_split_un.bam > barcode07/07_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode08_abv_500bp_split.fastq > barcode08/08_500_am_split.sam
samtools view -b -f 4 barcode08/08_500_am_split.sam > barcode08/08_500_am_split_un.bam
samtools fastq barcode08/08_500_am_split_un.bam > barcode08/08_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode09_abv_500bp_split.fastq > barcode09/09_500_am_split.sam
samtools view -b -f 4 barcode09/09_500_am_split.sam > barcode09/09_500_am_split_un.bam
samtools fastq barcode09/09_500_am_split_un.bam > barcode09/09_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode10_abv_500bp_split.fastq > barcode10/10_500_am_split.sam
samtools view -b -f 4 barcode10/10_500_am_split.sam > barcode10/10_500_am_split_un.bam
samtools fastq barcode10/10_500_am_split_un.bam > barcode10/10_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode11_abv_500bp_split.fastq > barcode11/11_500_am_split.sam
samtools view -b -f 4 barcode11/11_500_am_split.sam > barcode11/11_500_am_split_un.bam
samtools fastq barcode11/11_500_am_split_un.bam > barcode11/11_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode12_abv_500bp_split.fastq > barcode12/12_500_am_split.sam
samtools view -b -f 4 barcode12/12_500_am_split.sam > barcode12/12_500_am_split_un.bam
samtools fastq barcode12/12_500_am_split_un.bam > barcode12/12_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode13_abv_500bp_split.fastq > barcode13/13_500_am_split.sam
samtools view -b -f 4 barcode13/13_500_am_split.sam > barcode13/13_500_am_split_un.bam
samtools fastq barcode13/13_500_am_split_un.bam > barcode13/13_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode14_abv_500bp_split.fastq > barcode14/14_500_am_split.sam
samtools view -b -f 4 barcode14/14_500_am_split.sam > barcode14/14_500_am_split_un.bam
samtools fastq barcode14/14_500_am_split_un.bam > barcode14/14_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode15_abv_500bp_split.fastq > barcode15/15_500_am_split.sam
samtools view -b -f 4 barcode15/15_500_am_split.sam > barcode15/15_500_am_split_un.bam
samtools fastq barcode15/15_500_am_split_un.bam > barcode15/15_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode16_abv_500bp_split.fastq > barcode16/16_500_am_split.sam
samtools view -b -f 4 barcode16/16_500_am_split.sam > barcode16/16_500_am_split_un.bam
samtools fastq barcode16/16_500_am_split_un.bam > barcode16/16_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode17_abv_500bp_split.fastq > barcode17/17_500_am_split.sam
samtools view -b -f 4 barcode17/17_500_am_split.sam > barcode17/17_500_am_split_un.bam
samtools fastq barcode17/17_500_am_split_un.bam > barcode17/17_500_am_split_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode18_abv_500bp_split.fastq > barcode18/18_500_am_split.sam
samtools view -b -f 4 barcode18/18_500_am_split.sam > barcode18/18_500_am_split_un.bam
samtools fastq barcode18/18_500_am_split_un.bam > barcode18/18_500_am_split_un.fastq
