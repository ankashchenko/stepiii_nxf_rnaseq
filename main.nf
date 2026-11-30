#!/usr/bin/env nextflow

include { refindex_star } from './processes/refindex_star.nf'
include { qcontrol } from './processes/qcontrol.nf'
include { align } from './processes/align.nf'
include { trindex_kallisto } from './processes/trindex_kallisto.nf'
include { kallisto } from './processes/kallisto.nf'
include { featurecounts } from './processes/featurecounts.nf'
include { report } from './processes/report.nf'

workflow rna_seq {
  take:
  reads
  reference
  annotation
  transcriptome
  
  main:
  // STAR index:
  refindex_star(
    (reference.combine(annotation))
  )

  // kallisto index:
  trindex_kallisto(transcriptome)

  // Quality control:
  qcontrol(reads)

  // STAR alignment:
  star_input = qcontrol.out.reads
    .combine(refindex_star.out.index)
    .map{ sid, r1, r2, index -> tuple(index, sid, r1, r2)}
  align(star_input)
  
  // kallisto:
  kallisto_input = qcontrol.out.reads
    .combine(trindex_kallisto.out.index)
    .map { sid, r1, r2, index -> tuple(index, sid, r1, r2)}
  kallisto(kallisto_input)
  
  // featurecounts:
  featurecounts_input = align.out.bam
    .combine(annotation)
    .map { sid, bam, gtf -> tuple(gtf, sid, bam)}

  featurecounts(featurecounts_input)

  // MultiQC
//   kallisto_json = kallisto.out.json.map { file ->
//     tuple(file.baseName.replace('.json', ''), file)
//   }

  report_input = qcontrol.out.json
    .mix(align.out.log)
    //.mix(kallisto_json.map { sid, file -> file })
    .mix(featurecounts.out.summary)
    .collect()

  report(report_input)
  
  emit:
  multiqc_html = report.out.multiqc_html
}

workflow {
    main:
    reads = channel.fromFilePairs(params.reads)
    reference = channel.value(file(params.reference))
    annotation = channel.value(file((params.annotation)))
    transcriptome = channel.value(file(params.transcriptome))
    reads.view { sid, files -> "READS: ${sid} -> ${files}" }

    rna_seq(reads, reference, annotation, transcriptome)

    publish:
    multiqc_html = rna_seq.out.multiqc_html
}

output {
    multiqc_html {
        path 'report_publish'
        mode 'copy'
    }
}