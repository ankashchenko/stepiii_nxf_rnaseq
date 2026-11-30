process align {
    conda 'bioconda::star bioconda::samtools'
    publishDir 'results/align', mode: 'copy'
    tag "$sid"
    cpus 2


    input:
    tuple path(reference), val(sid), path(reads1), path(reads2)

    output:
    tuple val(sid), path("${sid}.bam"), emit: bam
    path("${sid}_Log.final.out"), emit: log

    script:
    """
    STAR --genomeDir ${reference} \
        --runThreadN ${task.cpus} \
        --readFilesIn ${reads1} ${reads2} \
        --outFileNamePrefix ${sid}_ \
        --outSAMtype BAM SortedByCoordinate \
        --outSAMunmapped Within \
        --outSAMattributes Standard
        
        mv ${sid}_Aligned.sortedByCoord.out.bam ${sid}.bam
        samtools index ${sid}.bam
    """

}