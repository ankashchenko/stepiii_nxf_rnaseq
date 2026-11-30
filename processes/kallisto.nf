process kallisto {
    conda 'bioconda::kallisto'
    publishDir 'results/counts/kallisto', mode: 'copy'
    tag "$sid"
    cpus 2


    input:
    tuple path(kallisto_index), val(sid), path(reads1), path(reads2)

    output:
    path("${sid}/abundance.tsv"), emit: results
    path("kallisto_report/${sid}/run_info.json"), emit: json

    script:
    """
    kallisto quant \
        ${reads1} ${reads2} \
        -i ${kallisto_index} \
        -o ${sid} \
        -t ${task.cpus}
    
    mkdir -p kallisto_report/${sid}
    cp ${sid}/run_info.json kallisto_report/${sid}/run_info.json
    """

}