#!/bin/bash

#SBATCH --job-name=minimp_am
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=2000
#SBATCH --time=03:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger

module add minimap2
module add SAMtools/1.16.1-GCC-11.3.0
cd /scratch/hp3508fu/Passage_5_trizol/SUP_basecalling/pass/Demultiplexed/

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode01_prchp.fastq > barcode01/01_prchp_am.sam
samtools view -b -f 4 barcode01/01_prchp_am.sam > barcode01/01_prchp_am_un.bam
samtools fastq barcode01/01_prchp_am_un.bam > barcode01/01_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode02_prchp.fastq > barcode02/02_prchp_am.sam
samtools view -b -f 4 barcode02/02_prchp_am.sam > barcode02/02_prchp_am_un.bam
samtools fastq barcode02/02_prchp_am_un.bam > barcode02/02_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode03_prchp.fastq > barcode03/03_prchp_am.sam
samtools view -b -f 4 barcode03/03_prchp_am.sam > barcode03/03_prchp_am_un.bam
samtools fastq barcode03/03_prchp_am_un.bam > barcode03/03_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode04_prchp.fastq > barcode04/04_prchp_am.sam
samtools view -b -f 4 barcode04/04_prchp_am.sam > barcode04/04_prchp_am_un.bam
samtools fastq barcode04/04_prchp_am_un.bam > barcode04/04_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode05_prchp.fastq > barcode05/05_prchp_am.sam
samtools view -b -f 4 barcode05/05_prchp_am.sam > barcode05/05_prchp_am_un.bam
samtools fastq barcode05/05_prchp_am_un.bam > barcode05/05_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode06_prchp.fastq > barcode06/06_prchp_am.sam
samtools view -b -f 4 barcode06/06_prchp_am.sam > barcode06/06_prchp_am_un.bam
samtools fastq barcode06/06_prchp_am_un.bam > barcode06/06_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode07_prchp.fastq > barcode07/07_prchp_am.sam
samtools view -b -f 4 barcode07/07_prchp_am.sam > barcode07/07_prchp_am_un.bam
samtools fastq barcode07/07_prchp_am_un.bam > barcode07/07_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode08_prchp.fastq > barcode08/08_prchp_am.sam
samtools view -b -f 4 barcode08/08_prchp_am.sam > barcode08/08_prchp_am_un.bam
samtools fastq barcode08/08_prchp_am_un.bam > barcode08/08_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode09_prchp.fastq > barcode09/09_prchp_am.sam
samtools view -b -f 4 barcode09/09_prchp_am.sam > barcode09/09_prchp_am_un.bam
samtools fastq barcode09/09_prchp_am_un.bam > barcode09/09_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode10_prchp.fastq > barcode10/10_prchp_am.sam
samtools view -b -f 4 barcode10/10_prchp_am.sam > barcode10/10_prchp_am_un.bam
samtools fastq barcode10/10_prchp_am_un.bam > barcode10/10_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode11_prchp.fastq > barcode11/11_prchp_am.sam
samtools view -b -f 4 barcode11/11_prchp_am.sam > barcode11/11_prchp_am_un.bam
samtools fastq barcode11/11_prchp_am_un.bam > barcode11/11_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode12_prchp.fastq > barcode12/12_prchp_am.sam
samtools view -b -f 4 barcode12/12_prchp_am.sam > barcode12/12_prchp_am_un.bam
samtools fastq barcode12/12_prchp_am_un.bam > barcode12/12_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode13_prchp.fastq > barcode13/13_prchp_am.sam
samtools view -b -f 4 barcode13/13_prchp_am.sam > barcode13/13_prchp_am_un.bam
samtools fastq barcode13/13_prchp_am_un.bam > barcode13/13_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode14_prchp.fastq > barcode14/14_prchp_am.sam
samtools view -b -f 4 barcode14/14_prchp_am.sam > barcode14/14_prchp_am_un.bam
samtools fastq barcode14/14_prchp_am_un.bam > barcode14/14_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode15_prchp.fastq > barcode15/15_prchp_am.sam
samtools view -b -f 4 barcode15/15_prchp_am.sam > barcode15/15_prchp_am_un.bam
samtools fastq barcode15/15_prchp_am_un.bam > barcode15/15_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode16_prchp.fastq > barcode16/16_prchp_am.sam
samtools view -b -f 4 barcode16/16_prchp_am.sam > barcode16/16_prchp_am_un.bam
samtools fastq barcode16/16_prchp_am_un.bam > barcode16/16_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode17_prchp.fastq > barcode17/17_prchp_am.sam
samtools view -b -f 4 barcode17/17_prchp_am.sam > barcode17/17_prchp_am_un.bam
samtools fastq barcode17/17_prchp_am_un.bam > barcode17/17_prchp_am_un.fastq

minimap2 -a -t 4 /scratch/hp3508fu/References/ApMel_ref.mmi barcode18_prchp.fastq > barcode18/18_prchp_am.sam
samtools view -b -f 4 barcode18/18_prchp_am.sam > barcode18/18_prchp_am_un.bam
samtools fastq barcode18/18_prchp_am_un.bam > barcode18/18_prchp_am_un.fastq
