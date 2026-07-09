#!/bin/bash

#SBATCH --job-name=minimp_am_B
#SBATCH --mail-user=hp3508fu@zedat.fu-berlin.de
#SBATCH --mail-type=end
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem-per-cpu=1000
#SBATCH --time=04:00:00
#SBATCH --qos=standard
#SBATCH --partition=main,scavenger

module add minimap2
module add SAMtools/1.16.1-GCC-11.3.0

cd /scratch/hp3508fu/Passage_1_trizol/SUP_basecalling/pass/Demultiplexed/

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode01/01_prchp_am_un.fastq > barcode01/01_prchp_Ref_P.sam
samtools view -b -f 4 barcode01/01_prchp_Ref_P.sam > barcode01/01_prchp_Ref_P_un.bam
samtools fastq barcode01/01_prchp_Ref_P_un.bam > barcode01/01_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode01/01_prchp_Ref_P.sam > barcode01/01_prchp_Ref_P_map.bam
samtools fastq barcode01/01_prchp_Ref_P_map.bam > barcode01/01_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode02/02_prchp_am_un.fastq > barcode02/02_prchp_Ref_P.sam
samtools view -b -f 4 barcode02/02_prchp_Ref_P.sam > barcode02/02_prchp_Ref_P_un.bam
samtools fastq barcode02/02_prchp_Ref_P_un.bam > barcode02/02_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode02/02_prchp_Ref_P.sam > barcode02/02_prchp_Ref_P_map.bam
samtools fastq barcode02/02_prchp_Ref_P_map.bam > barcode02/02_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode03/03_prchp_am_un.fastq > barcode03/03_prchp_Ref_P.sam
samtools view -b -f 4 barcode03/03_prchp_Ref_P.sam > barcode03/03_prchp_Ref_P_un.bam
samtools fastq barcode03/03_prchp_Ref_P_un.bam > barcode03/03_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode03/03_prchp_Ref_P.sam > barcode03/03_prchp_Ref_P_map.bam
samtools fastq barcode03/03_prchp_Ref_P_map.bam > barcode03/03_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode04/04_prchp_am_un.fastq > barcode04/04_prchp_Ref_P.sam
samtools view -b -f 4 barcode04/04_prchp_Ref_P.sam > barcode04/04_prchp_Ref_P_un.bam
samtools fastq barcode04/04_prchp_Ref_P_un.bam > barcode04/04_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode04/04_prchp_Ref_P.sam > barcode04/04_prchp_Ref_P_map.bam
samtools fastq barcode04/04_prchp_Ref_P_map.bam > barcode04/04_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode05/05_prchp_am_un.fastq > barcode05/05_prchp_Ref_P.sam
samtools view -b -f 4 barcode05/05_prchp_Ref_P.sam > barcode05/05_prchp_Ref_P_un.bam
samtools fastq barcode05/05_prchp_Ref_P_un.bam > barcode05/05_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode05/05_prchp_Ref_P.sam > barcode05/05_prchp_Ref_P_map.bam
samtools fastq barcode05/05_prchp_Ref_P_map.bam > barcode05/05_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode06/06_prchp_am_un.fastq > barcode06/06_prchp_Ref_P.sam
samtools view -b -f 4 barcode06/06_prchp_Ref_P.sam > barcode06/06_prchp_Ref_P_un.bam
samtools fastq barcode06/06_prchp_Ref_P_un.bam > barcode06/06_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode06/06_prchp_Ref_P.sam > barcode06/06_prchp_Ref_P_map.bam
samtools fastq barcode06/06_prchp_Ref_P_map.bam > barcode06/06_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode07/07_prchp_am_un.fastq > barcode07/07_prchp_Ref_P.sam
samtools view -b -f 4 barcode07/07_prchp_Ref_P.sam > barcode07/07_prchp_Ref_P_un.bam
samtools fastq barcode07/07_prchp_Ref_P_un.bam > barcode07/07_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode07/07_prchp_Ref_P.sam > barcode07/07_prchp_Ref_P_map.bam
samtools fastq barcode07/07_prchp_Ref_P_map.bam > barcode07/07_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode08/08_prchp_am_un.fastq > barcode08/08_prchp_Ref_P.sam
samtools view -b -f 4 barcode08/08_prchp_Ref_P.sam > barcode08/08_prchp_Ref_P_un.bam
samtools fastq barcode08/08_prchp_Ref_P_un.bam > barcode08/08_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode08/08_prchp_Ref_P.sam > barcode08/08_prchp_Ref_P_map.bam
samtools fastq barcode08/08_prchp_Ref_P_map.bam > barcode08/08_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode09/09_prchp_am_un.fastq > barcode09/09_prchp_Ref_P.sam
samtools view -b -f 4 barcode09/09_prchp_Ref_P.sam > barcode09/09_prchp_Ref_P_un.bam
samtools fastq barcode09/09_prchp_Ref_P_un.bam > barcode09/09_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode09/09_prchp_Ref_P.sam > barcode09/09_prchp_Ref_P_map.bam
samtools fastq barcode09/09_prchp_Ref_P_map.bam > barcode09/09_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode10/10_prchp_am_un.fastq > barcode10/10_prchp_Ref_P.sam
samtools view -b -f 4 barcode10/10_prchp_Ref_P.sam > barcode10/10_prchp_Ref_P_un.bam
samtools fastq barcode10/10_prchp_Ref_P_un.bam > barcode10/10_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode10/10_prchp_Ref_P.sam > barcode10/10_prchp_Ref_P_map.bam
samtools fastq barcode10/10_prchp_Ref_P_map.bam > barcode10/10_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode11/11_prchp_am_un.fastq > barcode11/11_prchp_Ref_P.sam
samtools view -b -f 4 barcode11/11_prchp_Ref_P.sam > barcode11/11_prchp_Ref_P_un.bam
samtools fastq barcode11/11_prchp_Ref_P_un.bam > barcode11/11_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode11/11_prchp_Ref_P.sam > barcode11/11_prchp_Ref_P_map.bam
samtools fastq barcode11/11_prchp_Ref_P_map.bam > barcode11/11_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode12/12_prchp_am_un.fastq > barcode12/12_prchp_Ref_P.sam
samtools view -b -f 4 barcode12/12_prchp_Ref_P.sam > barcode12/12_prchp_Ref_P_un.bam
samtools fastq barcode12/12_prchp_Ref_P_un.bam > barcode12/12_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode12/12_prchp_Ref_P.sam > barcode12/12_prchp_Ref_P_map.bam
samtools fastq barcode12/12_prchp_Ref_P_map.bam > barcode12/12_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode13/13_prchp_am_un.fastq > barcode13/13_prchp_Ref_P.sam
samtools view -b -f 4 barcode13/13_prchp_Ref_P.sam > barcode13/13_prchp_Ref_P_un.bam
samtools fastq barcode13/13_prchp_Ref_P_un.bam > barcode13/13_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode13/13_prchp_Ref_P.sam > barcode13/13_prchp_Ref_P_map.bam
samtools fastq barcode13/13_prchp_Ref_P_map.bam > barcode13/13_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode14/14_prchp_am_un.fastq > barcode14/14_prchp_Ref_P.sam
samtools view -b -f 4 barcode14/14_prchp_Ref_P.sam > barcode14/14_prchp_Ref_P_un.bam
samtools fastq barcode14/14_prchp_Ref_P_un.bam > barcode14/14_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode14/14_prchp_Ref_P.sam > barcode14/14_prchp_Ref_P_map.bam
samtools fastq barcode14/14_prchp_Ref_P_map.bam > barcode14/14_prchp_Ref_P_map.fastq

minimap2 -a -t 4 /scratch/hp3508fu/Passage_1_trizol/Ref_parent.mmi barcode15/15_prchp_am_un.fastq > barcode15/15_prchp_Ref_P.sam
samtools view -b -f 4 barcode15/15_prchp_Ref_P.sam > barcode15/15_prchp_Ref_P_un.bam
samtools fastq barcode15/15_prchp_Ref_P_un.bam > barcode15/15_prchp_Ref_P_un.fastq
samtools view -b -F 4 barcode15/15_prchp_Ref_P.sam > barcode15/15_prchp_Ref_P_map.bam
samtools fastq barcode15/15_prchp_Ref_P_map.bam > barcode15/15_prchp_Ref_P_map.fastq
