# DWV_ONT_analysis

This preliminary data analysis focuses on the long-read data generated from the MinION sequencer (Oxford Nanopore Technologies).
Analysing the pathogen profile of the deformed wing virus stocks obtained after a Caesium Chloride gradient-purification.
Tha viral RNA sequenced was isolated using TRIzol (Thermo Fisher Scientific), followed by a Poly-A tail based cDNA synthesis and amplification to prepare the sequencing library (PCR-cDNA Barcoding kit: SQK-PCB111.24).

The analysis tackles:
1. basecalling and demultuplexing of the raw nanopore data using Guppy
2. merging of fastq files and trimming the adapters/barcodes (both terminal and mid-strand) using Porechop
3. mapping and filtering the reads for DWV-B
4. removal of long mid-strand ambiguous sequences based on CIGAR string
5. mapping and assembly of reads
6. screening of contigs

This analysis is generated as part of a project on the experimental evolution of DWV.
