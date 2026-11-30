process report {
    conda 'bioconda::multiqc'
    publishDir 'results/report', mode: 'copy'

    input:
    path files

    output:
    path("multiqc_report.html"), emit: multiqc_html
    path("multiqc_data"), emit: data

    script:
    """
    multiqc .
    """

}