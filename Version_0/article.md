## Article

PTEN adequate  Huh7 cells and deficient Mahlavu Cells   --> PI3K-Akt-mTOR  pathway activities toward PI3K-alpha inhibitor and PI3K-beta inhibitor (TGX-221)
The results of original data and verification data are coninciding with each other. The cell line of Huh7 experimental groups there are both upregulated and downregulated genes. The groups H-S-Beta, H-Alpha, and H-Sor
are found the be significantly includes genes that are upregulated while H-Beta group is a prominent one that has upregulated genes. On the other hand, M-S-Beta and H-S-Alpha, and M-Beta are the three groups that are found
to be significantly possess genes that are down-regulated. Moreover, M-S-Beta and H-S-Alpha are the two groups that are prominently downregulated ones.


# Methods and Workflow

**Raw Fastq Files  -- Gene Count -- Deseq -- Visualisation -- Enrichment Analysis -- PPI Analysis**



<br>
<br>
<br>
<br>
<br>

## Table 1
<table>
<tr>
<th>Source Data</th>
<th>Verification Data</th>
</tr>
<tr>
<td>

| Cell Line | Treatment | UP Reg. Gen. | Down Reg. Gen. | Total DEGs |
| :--- | :--- | :---: | :---: | :---: |
| **Huh7** | SOR | 127 | 71 | 198 |
| **Huh7** | Alpha | 139 | 52 | 191 |
| **Huh7** | Beta | 4 | 1 | 5 |
| **Huh7** | S-Alpha | 16 | 171 | 187 |
| **Huh7** | S-Beta | 162 | 62 | 224 |
| **Mahlavu** | SOR | 17 | 21 | 38 |
| **Mahlavu** | Alpha | 66 | 39 | 105 |
| **Mahlavu** | Beta | 3 | 3 | 6 |
| **Mahlavu** | S-Alpha | 240 | 205 | 445 |
| **Mahlavu** | S-Beta | 2 | 103 | 105 |

</td>
<td>

| Cell Line | Treatment | UP Reg. Gen. | Down Reg. Gen. | Total DEGs |
| :--- | :--- | :---: | :---: | :---: |
| **Huh7** | SOR | 288 | 144 | 432 |
| **Huh7** | Alpha | 489 | 24 | 513 |
| **Huh7** | Beta | 5 | 6 | 11 |
| **Huh7** | S-Alpha | 199 | 346 | 545 |
| **Huh7** | S-Beta | 351 | 155 | 506 |
| **Mahlavu** | SOR | 37 | 14 | 51 |
| **Mahlavu** | Alpha | 377 | 70 | 447 |
| **Mahlavu** | Beta | 3 | 8 | 11 |
| **Mahlavu** | S-Alpha | 410 | 68 | 478 |
| **Mahlavu** | S-Beta | 30 | 163 | 193 |

</td>
</tr>
</table>
<br>
_Table 1 explains results to the differentially expressed gene values of both  source data and verification data. The source data and verification data includes two different cell lines Mahlavu and Huh7._ _Moreover, Huh7 cell line shows upregulated gene activity under Sorafenib treatment both source and verified data. Furthermore, the alpha treatment of the both cell line shows upregulated gene activity while combinatorial treatment of the S-Beta in both cell line still shows upregulated gene activity dominant. THe S-Alpha treatment of the Huh7 cell line has significant effect in the side of downregulation of genesThe Mahlavu cell line of both source and verified data SOR treatment has increased levels of upregulated genes while Alpha and combinatorial S-Alpha treatments shows the same effect in the direction of upregulation of genes. On the other hand, Mahlavu cell line S-Beta treatment significantly includes the effects of downregulated genes Beta treatment still shows this effect however combination with Sorafenib makes this change very prominent_
<br>
<br>
<br>
## MA Plot - Volcano Plot - Heatmap - GO and KEGG Enrichment Analysis 
<br>
## Pearson Correlation Analysis 
<br>
## Prize Collecting Steiner Tree



# Enrichment Analysis

<br>
<br>
<br>
## Figure 1
<br>
<br>


<img width="383" height="484" alt="heatmapEkran Alıntısı" src="https://github.com/user-attachments/assets/0c59045d-2af7-41fd-9be8-05491e282a66" />
<br>
<br>

Figure 1 shows the heatmap results of the both Huh7 and Mahlavu cell lines under the given single sorafenib, alpha, beta and their combinatiorial treatments. In the figure, it can be observed that based on the table 1 the most significantly upregulated and downregulated treatment groups were selected. Furthermore, the remaining groups which are absent in the heatmap analysis figure were the groups which not presenet prominent differentially expressed genes in their treatment groups.
<br>
<br>
<br>
<br>
Given figure 1 it can be observed together with the table 1 results, H-Sor group includes genes that are significantly upregulated. Comparing the H-DMSO group given in figure 1 to the H-SOR treatment it can be observed that some group of gene lineages are upregulated such as PLA2G4C, NRGC1, HDAC9, MT1B, RBM24, BIRC3, and some other group genes. Moreover, in this group, MT1X and MT1B genes were the two of the prominent gene groups that are upregulated contrary to the H-DMSO group. The M-DMSO group and H-DMSO group represented expressed genes were similar to each other together of the some differences. That is, given 61 of genes shows similar patterns to each other besides of some differences LINC03040, ACTA2, IGFL2, LINC02582, LCO124902477 were upregulated in M-DMSO groups which are downregulated in H-DMSO group. On the other hand, DUSP5, PCNA, SOCS1, SLC1A5, CHACH1 were the some group of genes that are upregulated in H-DMSO and downregulated in M-DMSO groups. PCAT2 and DHCR7 genes are the two genes displays similar effect of upregulation in H-DMSO groups and downregulation in M-DMSO groups prominently. Given remaining gene lineages shows similar patterns of upregulation and downregulation. Comparing the Huh7 cell line under the treatments of the alpha and combination to the sorafenib H-S-Alpha treatment group it can be observed that 61 given genes presents similar pattern of upregulation and downregulation. Moreover, the single treatment group H-Alpha presents more significant upregulation in the upregulated genes and downregulation in the downregulated genes in the given two treatment groups that can be concluded out single Alpha treatment group empowers the effect observed under the H-Alpha-Sorafenib group or Sorafenib reduces this upregulation and downregulation of given genes.  The combinatory treatment of sorafenib and beta groups to the two cell lines Huh7 and Mahlavu, the genes present similar expression profiles with some differences. The expression profile of M-S-Beta is similar to the M-DMSO group that implies treatment of sorafenib and beta groups represents nearly no effect on the group while the H-S-Beta group reverses the effects observed under the expression profile of the H-DMSO. That is there are 4 different gene lineages clades given in the figure, the upregulated 2 clades of the H-DMSO group were downregulated in the H-S-Beta group while one clade in the middle shows same profile and one clade were downregulated in the H-DMSO group and upregulated in the H-S-Beta group which one the clade in the upper part. Furthermore, the treatment group of H-DMSO and H-Alpha groups were shown similar expression profile with some differences. The given middle clade in the gene lineages of the heatmap, the alpha treatment presents upregulation of genes of this clade which are downregualted in H-DMSO group.
<br>
#In this part single treatment groups of the genes either Sorafenib or alpha group will be discussed based on their expression profiles in figure 1. The single treatment of sorafenib and alpha groups under the cell line Huh7 and their corresponding expression profiles differs prominently. While sorafenib treatment reverses the expression profiles observed under H-DMSO group, alpha groups represents similar expression profile with some significant upregulation of the gene lineage clade in the middle of the gene tree in the heatmap. In the following discussion those group of genes will be carried out under GO/KEGG enrichment analysis to investigate on their functional profiles.


Given groups H-DMSO, H-Alpha and H-SOR and H-S-Alpha groups presented genes will be determined and identified on their functional roles then to be compared with each other to investigate on the gene groups that are expressed differentially.
<br>
Groups            GENE LIST

<br>
H-DMSO        :      group 1 and group 2 genes were downregulated, group 3 genes were upregulated 
<br>
H-ALPHA       :  group 2 genes prominently upregulated, group 3 genes upregulated, group 1 genes downregulated
<br>
H-S-ALPHA     :   group 1 and group 3 genes were downregulated while group 2 genes slightly upregulated 
<br>
H-SOR         : group2 and group 3 genes downregulated
<br>
<br>
<br>
<br>
Group 1:
PLA2G4C, NRG1, HDAC9, MT1B, RBM24, BIRC3, MT1E, MT2A, CASZ1, NEURL3, MT1X, CXCL10, MT1F, TBX4, CLDN19, MAP2K6, SLC40A1
<br>
Group 2:
MGC16275, RBPJL, MATN4, OR5AU1, SELPLG, CASS4, TMEM119, OPRD1, MPIG6B, LOC105378644, PDE1B, NCKAP1L, RASSF2, AFM, CFAP61, PAK6, CHD5
<br>
Group 3:
DUSP6, PCAT2, DHCR7, SCD, MTCO2P2, MT-CO2, MTCO1P40, MIR12136, LDLR, INSIG1, LINC03040, ACTA2, IGFL2-AS1, LINC02582, LOC124902477, ETV5, MTCO1P53, MRC2, KCNE4, EGR1, SPRY4, CPA4, CHAC1, SLC1A5, SOCS1, PCNA, DUSP5
<br>
<br>
<br>
<br>
<br>
<br>
Narci et.al. (2022) indicates that the expression profiles of Huh7 and Mahlavu cells shows different patterns in terms of the separation of DEGs into different groups. This result is also supported based on the figure 1 heatmap above. That is, the DEGs of Huh7 cells were divided into more groups than the Mahlavu cells. The DEGs of Huh7 were found to vary in different treatments widely. Moreover, the genes expression profiles of the EGR1, LINC00641, MIR6723, FOSB and ACTA2 are observed to vary in different treatment groups.
<br>
<br>
EGR1 gene is differentially expressed in different treatment groups. It is downregulated in H-S-Alpha, H-Sor and H-S-Beta groups while it shows a slightly upregulation pattern in H-DMSO, H-Alpha M-DMSO, and M-S-Beta group. Woodson and Hall (2022) states that EGR1 is a transcription factor that belongs to the mammalian cell and has a multifunctional role that is capable to switch on/off gene expression profiles. The stimuli achieved by EGR1 gene is various and range from apoptosis, growth factor change, cytokines and stress related responses. Moreover, it is stated that it has a significant role in the signaling pathways and is considered to be a convergence point. The experimental design conducted in the given article Narci et.al. (2022), different cell lines Huh7 and Mahlavu hepatocellular carninoma cells are treated under different multikinase inhibitors alpha and beta and a fda approved drug sorafenib. Those multikinase inhibitors and drugs has a impact on the pathway PI3K/Akt/mTOR. Observing the change in the expression profile of transcription factor EGR1 it can be observed that H-S-Beta, H-S-Alpha and H-SOR groups downregulate EGR1 gene contrary to the H-DMSO group where EGR1 is upregulated.
<br>
<br>
<br>
<br>

Woodson and Hall (2022) states that EGR1 has a wide range of roles varying from memory formation and neuronal activity. On the other hand, it becomes a significant research area under topics of cancer due to its paradoxical role presents differently. This paradoxical role is about its activity as tumor supressor gene or an oncogene. While in gastric and prostate cancer found out  its role  as overexpression in tumor cells than the surrounding tissues, it has a tumor supression gene activity on the other genes such as p53, pten by changing the growth factor acitivity. Skelton, Stan and Luikart (2020) states that PTEN is regulates PI3k/Akt pathway by removing a phosphate group from a lipid molecule and converts PIP3 into PIP2 that resulted in interference to the PI3K and a shotdown in the PI3K/Akt pathway which slows down cell proliferation as a results promotes the apoptosis processes. The EGR1 is upregulated in H-DMSO and M-DMSO group which groups took no treatment on the hepatocellular carcinoma cells. Moreover, Huh7 cells were PTEN adequate and Mahlavu cells PTEN deficient. EGR1 may act as tumor supressor by interfering with PTEN. The upregulation of EGR1 in both PTEN adequate and deficient Mahlavu cells may be a consequence of stress response that make the cells to turn into apotosis stage. On the other hand, the downregulation of the EGR1 gene H-S-Alpha, H-Sor, and H-S-Beta may be the consequences of the treatments  sorafenib, alpha, and beta groups. This may rescue the cell from being moved towards apoptosis. and may show the impact of the given alpha, beta and sorafenib treatment.

<br>
<br>
#References
<br>
<br>
Woodson, C. M., & Kehn-Hall, K. (2022). Examining the role of EGR1 during viral infections. Frontiers in microbiology, 13, 1020220. 
<br>
https://doi.org/10.3389/fmicb.2022.1020220
<br>
<br>
<br>
Narci, K., Kahraman, D. C., Koyas, A., Ersahin, T., Tuncbag, N., & Atalay, R. C. (2022). Context dependent isoform specific PI3K inhibition confers drug resistance in hepatocellular carcinoma cells. BMC cancer, 22(1), 320.
<br>
https://doi.org/10.1186/s12885-022-09357-y
<br>
<br>
Skelton, P. D., Stan, R. V., & Luikart, B. W. (2020). The Role of PTEN in Neurodevelopment. Molecular neuropsychiatry, 5(Suppl 1), 60–71.
<br>
https://doi.org/10.1159/000504782
<br>
<br>


























