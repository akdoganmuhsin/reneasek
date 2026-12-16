**Muhsin Akdoğan**&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;**15.12.2026** 
<br>
**2426963**
###&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;Differential Expression Analysis of Hepatocellular Carcinoma Cell Samples
## Introduction
The aim of this study is to investigate on the differentially expressed genes of the samples under different cell lines. PTEN adequate Huh7 and deficient Mahlavu cell lines are given under different treatments. Those treatments include Sorafenib, multikinase inhibitors which are named as alpha and beta and combination of Sorafenib to these multikinase inhibitors as S-Alpha and S-Beta. There is a control group including H-DMSO and M-DMSO, and the treatment groups for each cell line,H-SOR, H-Alpha, H-Beta, H-S-Alpha, and H-S-Beta, in total 6 for each group and 12 samples. Furthermore, the multikinase inhibitors that acts on the PI3K/AKT/mTOR pathway were given as alpha and beta different isoforms. The alpha is the  PIK-75 and the beta isoform were the TGX-221. These two of the isoforms targeting the same pathway but the transcription factor family they do target has differences.
<br>
## Methods
For this study the method is the make gene quantification with tool Kallisto and use those gene counts to make DeSeq analysis in R environment. DeSeq outcomes are given as table and heatmap results. The functional profiling of the genes that have specific features such as shared significantly with two of the groups or dominantly exists within a group are investigated with the tool Go:Profiler an annotation tool based on gene presence in the sample is used.
<br>
## Results
The analysis and gene quantification, differentially expressed gene analysis of Huh7 and Mahlavu cell lines of different treatment groups sorafenib, alpha, beta, S-Alpha, and S-Beta are given as DeSeq table in figure 2, the number of upregulated, downregulated, and total number of genes is shown. The figure 1 shows the principal component analysis of each cell line Huh7 and Mahlavu and treatment groups observed to be separated in PCA1 %97 and PCA2 %1 variance. Furthermore, the figure 3 shows the heatmap analyis of given samples based on Huh7-Dominant, Mahlavu-Dominant and shared responses of the top 50 genes selected based on the significance of log2fc and padj values.
<br>
<br>
<br>
**Figure 1**
<br>
<img width="2100" height="1500" alt="Kallisto_PCA_plot" src="https://github.com/user-attachments/assets/3a97c1de-9d3e-4872-bd8f-6520e62534c2" />
<br>
**Figure 1**. This PCA plot explains the variation that belongs to different cell lines and each treatment group. The treatment groups are well separated to cell lines. The PC1 explains the distribution from the left-right direction that groups distributed based on their cell line type Huh7 and Mahlavu PC1 %97. On the other hand, the PCA2 %1 explains the separation from top-bottom direction the different treatment groups. PCA1 %97 indicates that the groups mainly and significantly separated based on the type of the cell line. On the other hand, the variation explained by the PCA2 is lower and less significant effect besides of the type of the cell line. 
<br>
<br>
**Figure 2**
<br>
<br>
<br>
<img width="2991" height="1503" alt="Kallisto_DEG_Summary_Table" src="https://github.com/user-attachments/assets/a951ffde-4489-4a6e-8858-ead72be71572" />
<br>
**Figure 2**. This figure explains the gene counts of each treatment group given to Huh7 and Mahlavu cell lines. It can be observed that the H-Alpha and H-S-Beta groups has upregulated genes prominently. Comprary to the downregulated and upregulated gene numbers, H-Sor, H-S-Alpha, M-Sor, M-Alpha, and M-Beta has similar numbers of genes. Moreover, M-S-Beta group includes genes that are significantly downregulated.
<br>
<br>
<br>
**Figure 3**
<br>
<img width="2850" height="3450" alt="Kallisto_Top50_3Groups_Split_Heatmap" src="https://github.com/user-attachments/assets/91c1c4a5-4317-4fbd-ba3a-2247eed7c0d1" />
<br>
**Figure 3**. This figur explains the heatmap of given treatments that are filtered out to be significant under the log2fc, p-adj value parameters the top 50 genes. The reponse pattern is shown that the shared responses of Huh7 and Mahlavu Cells, Huh7-Dominant, and Mahlavu-Dominant given two of the cell lines Huh7 and Mahlavu and different treatment groups to each cell line, sorafenib, alpha, beta, S-Alpha, and S-Beta.
<br>
**Gene Enrichment Analysis**
<br>
The given list of following genes "BLOC1S5-TXNDC5, SMG1P1, H2AC19, MIA-RAB4B, ENSG00000286331, ENSG00000273199, CRABP2, ENSG00000278996, ENSG00000284809, MPIG6B, WFIKKN2, ENSG00000286032, CDC27P1," are found to be significantly upregulated in both Mahlavu and Huh7 cell lines under the treatments of M-Alpha, H-Alpha & H-S-Alpha, M-S-Alpha shared as common. Furthermore, the gene AARD is found to be expressed significantly in the Mahlavu cell line only and M-S-Alpha and M-Alpha treatments groups. Moreover the genes "DUSP6, ENSG00000267580, PCNA" are found to be prominently downregulated with the Huh7 cell line and H-Sor, H-Alpha, H-S-Alpha, and H-S-Beta. On the other hand, there is a difference in the given genes expression profiles of "ENSG00000272540, ENSG00000289720, SYNC, ENSG00000259976, SYNPO, ENSG00000125695, ITGB1P1, BIVM-ERCC5" in Mahlavu and Huh7 cell lines. While given genes were upregulated significantly in near all treatments of the Huh7 cell line except of the H-Beta group, they are significantly downregulated in M-Alpha and M-S-Alpha groups. Moreover, the genes "ENSG00000262526, ENSG00000263244, ENSG00000280064, ENSG00000263986, ENSG00000176868, ENSG00000255114, EGR1, ENSG00000257342, ENSG00000262160, ENSG00000282416, ENSG00000279364, ENSG00000260465" are found to be significantly upregulated in Mahlavu cell line group under the treatments of the M-Alpha and M-S-Alpha group ;however, their expression profiles is reversed in Huh7 cell line nearly in the all treatments group except the H-Beta group. The gene groups "DUSP6, ENSG00000267580, PCNA, MT2A, DUSP8, MT1X, MT1E, MT1F, MATN4, RBPJL, LHFPL4, ENSG00000286252, CDC27P3, CHD5, MRC2" has an upregulation trend in H-Alpha and H-S-Alpha groups except the downregulation of DUSP6, ENSG00000267580, and PCNA while those gene groups were have similar weights on the upregulation and downregulation in all treatment groups of Mahlavu cell lines.
<br>
<br>


## Discussion
<br>

## References 

<br>
Narci et.al. (2022), Context dependent Inhibition of Isoform Specific Multi-Kinase Inhibitor

