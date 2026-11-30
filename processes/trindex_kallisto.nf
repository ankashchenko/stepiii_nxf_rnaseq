process trindex_kallisto {
    conda 'bioconda::kallisto'
    tag "kallisto_index"
    cpus 2


    input:
    path transcriptome

    output:
    path "kallisto_index.idx", emit: index

    script:
    """
    kallisto index \
        -i kallisto_index.idx \
        ${transcriptome}

    """

}