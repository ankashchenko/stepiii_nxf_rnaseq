process kallisto {
    conda 'bioconda::kallisto'
    publishDir 'results/counts/kallisto', mode: 'copy'
    tag "$sid"
    cpus 2


    input:
    tuple path(kallisto_index), val(sid), path(reads1), path(reads2)

    output:
    path("${sid}/abundance.tsv"), emit: results
    path("${sid}/run_info.json"), emit: json
    path("${sid}.kallisto.log"), emit: log
    

    script:
    """
    kallisto quant \
        ${reads1} ${reads2} \
        -i ${kallisto_index} \
        -o ${sid} \
        -t ${task.cpus} > ${sid}.kallisto.log 2>&1
    """

}