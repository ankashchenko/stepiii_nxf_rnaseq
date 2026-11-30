process refindex_star {
    conda 'bioconda::star'
    tag "STAR_index"

    input:
    tuple path(reference), path(annotation)
    
    output:
    path "star_index", emit: index
    
    script:
    """
    mkdir star_index

    STAR --runThreadN ${task.cpus} \
        --runMode genomeGenerate \
        --genomeDir star_index \
        --genomeFastaFiles ${reference} \
        --sjdbGTFfile ${annotation} \
        --sjdbOverhang 99 \
        --genomeSAindexNbases 10
    """

}