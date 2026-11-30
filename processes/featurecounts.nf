process featurecounts {
    conda 'bioconda::subread'
    publishDir 'results/counts/featurecounts', mode: 'copy'
    tag "$sid"
    cpus 2


    input:
    tuple path(annotation), val(sid), path(bam)

    output:
    path("${sid}_counts.txt"), emit: counts
    path("${sid}_counts.txt.summary"), emit: summary

    script:
    """
    featureCounts \
        -T ${task.cpus} \
        -a ${annotation} \
        -p --countReadPairs \
        -o ${sid}_counts.txt \
        ${bam}

    """
}