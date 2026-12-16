**Kısım A**

# 1. Miniconda hook'unu aktif et ve mevcut ortamları gör
eval "$(/arf/home/muakdogan/miniconda3/bin/conda shell.bash hook)"
conda env list

# 2. Yeni kallisto_env ortamını oluştur ve aktif et
conda create -n kallisto_env -c bioconda -c conda-forge kallisto gffread -y
conda activate kallisto_env

# 3. Kurulumu doğrula
kallisto version
gffread --version


**Kısım B**
cd /arf/scratch/muakdogan/acacar
#gtf'teki her transkriptin ekzon koordinatlarını genom üzerinden birleştirip transkript dizisini çıkarır.
gffread -w transcripts.fa -g reference.fa annotation.gtf  
head -n 4 transcripts.fa

# üst kısımda transcript.fa çıktı transkript fasta dosyasıdır, reference.fa da genom fasta dosyasıdır. annotation.gtf de gen transkript anotasyonunu içeren dosyadır.
# head komutu ile başlayan kısım da fasta nın ilk dört satırına bakıp dosyanın düzgünlüğünü kontrol eder.

**Kısım C**

cd /arf/scratch/muakdogan/acacar

cat << 'EOF' > sub_kallisto.sh
#!/bin/bash
#SBATCH -J kallisto_acacar
#SBATCH -A muakdogan
#SBATCH -p debug
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -c 56
#SBATCH --time=00:45:00
#SBATCH --output=%j_kallisto.out
#SBATCH --error=%j_kallisto.err

# 1. Miniconda ve kallisto_env ortamını aktif et
eval "$(/arf/home/muakdogan/miniconda3/bin/conda shell.bash hook)"
conda activate kallisto_env

cd /arf/scratch/muakdogan/acacar

# 2. Transkriptom indeksini oluştur (yoksa)
if [ ! -f "transcripts.idx" ]; then
    echo "[+] kallisto index oluşturuluyor..."
    kallisto index -i transcripts.idx transcripts.fa
else
    echo "[+] Mevcut transcripts.idx kullanılıyor."
fi

# 3. Numune ID -> Biyolojik Koşul eşleştirme sözlüğü
declare -A SAMPLE_MAP=(
    ["109"]="H-DMSO"
    ["110"]="H-SOR"
    ["111"]="H-ALPHA"
    ["112"]="H-S-ALPHA"
    ["113"]="H-BETA"
    ["114"]="H-S-BETA"
    ["115"]="M-DMSO"
    ["116"]="M-SOR"
    ["117"]="M-ALPHA"
    ["118"]="M-S-ALPHA"
    ["119"]="M-BETA"
    ["121"]="M-S-BETA"
)

mkdir -p Kallisto_Quant

# 4. 12 tek uçlu (single-end) FASTQ dosyasını sırayla kuantifiye et
for fq in Raw_Reads/*.fq.gz; do
#yol kısmını atıp sadece dosya adını alıyormuş.
    fname=$(basename "$fq")
    id=$(echo "$fname" | grep -oP '(?<=-)\d{3}(?=_L)')
    sname="${SAMPLE_MAP[$id]}"

    if [ -z "$sname" ]; then
        echo "[!] Uyarı: $fname için ID eşleşmesi bulunamadı, atlanıyor."
        continue
    fi

    echo "[+] İşleniyor: $sname (ID: $id) <- $fname"
    kallisto quant \
        -i transcripts.idx \   #index dosyası
        -o "Kallisto_Quant/${sname}" \    #çıktı klasörü
        --single \    #tek uçlu okumalar
        -l 200 \      #tahmini ortalama fragman uzunluğu
        -s 20 \       #fragman uzunluğu standart sapması
        -t 56 \          #iş parçacığı sayısı
        "$fq"
done

echo "=== Tüm Kallisto kuantifikasyon işlemleri tamamlandı ==="
EOF

sbatch sub_kallisto.sh


**Kısım D**

cd /arf/scratch/muakdogan/acacar

# annotation.gtf içinden transcript_id -> gene_name (veya yoksa gene_id) haritasını çıkar
awk -F'\t' '$3 == "transcript" {      #sadece transkript satırlarını işliyor
    match($9, /transcript_id "([^"]+)"/, tx);     #sırasıyla transkript id, gene name ve gene id değerleridir
    match($9, /gene_name "([^"]+)"/, gn);   
    match($9, /gene_id "([^"]+)"/, gi);     
    g = (gn[1] != "" ? gn[1] : gi[1]);    
    if (tx[1] != "" && g != "") print tx[1] "\t" g; # (son üç satır) gene name varsa yoksa gene id kullanır ikisi de doluysa transkript<>gen yazdırır.
}' annotation.gtf | sort -u > tx2gene.tsv

#aşağıdaki kod satırı kuantifikasyon sonuçlarını ve tx2gene dosyasını tek bir sıkıştırılmış arşive kaydeder.
head -n 5 tx2gene.tsv
tar -czvf kallisto_results_for_local.tar.gz Kallisto_Quant/ tx2gene.tsv


#yerel bilgisayara çekme cmd üzerinden

scp muakdogan@172.16.6.11:/arf/scratch/muakdogan/acacar/kallisto_results_for_local.tar.gz "C:/Users/Sistem-PC/Desktop/şanslı/ACACAR/"



**Kısım E**

if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")

BiocManager::install(c("tximport", "DESeq2", "rhdf5"), update = FALSE, ask = FALSE)
#deseq normalizasyon ve diferansiyel ifade kontrolu yapar
# rhdf5 kallistonun .h5 dosyalarını okur
#tximport kallisto çıktısını gen düzeyine toplar

**Kısım F Deseq kısmı**

# ==============================================================================
# KALLISTO + TXIMPORT + DESEQ2 & RESPONSE-STRATIFIED HEATMAP PIPELINE
# ==============================================================================
# ÇALIŞTIRMA KILAVUZU (RStudio Desktop):
# 1. Gereksinimler : Çalışma dizininde 'Kallisto_Quant/<Örnek>/abundance.tsv'
#                    klasörleri ve 'tx2gene.tsv' dosyası bulunmalıdır.
# 2. Navigasyon    : RStudio'da sağ üstteki 'Outline' ikonuna (veya Ctrl+Shift+O)
#                    tıklayarak aşağıdaki #### bölümleri arasında atlayabilirsin.
# 3. Akıllı Önbellek: 'Kallisto_Normalized_VST_Matrix_12Samples.csv' zaten
#                    diskte varsa 1. bölüm ağır DESeq2 adımını atlar ve doğrudan
#                    görselleştirme/sınıflandırma adımlarını saniyeler içinde üretir.
#                    (DESeq2'yi sıfırdan çalıştırmak için bu CSV'yi sil veya adını değiştir.)
# 4. Çıktılar      : Tüm CSV, PNG ve GO/STRING uyumlu TXT dosyaları çalışma
#                    dizinine (C:/Users/Sistem-PC/Desktop/şanslı/ACACAR) kaydedilir.
# ==============================================================================

#### 0. Ortam Kurulumu ve Yardımcı Fonksiyonlar ####
setwd("C:/Users/Sistem-PC/Desktop/şanslı/ACACAR")

library(tximport)    #kallisto ile gen düzeyi sayımı
library(DESeq2)      #normalizasyon, vst
library(dplyr)        #veri işleme kütüphanesi
library(ggplot2)     #gg
library(pheatmap)    #heatmap 
library(gridExtra)   #tablo ozellikleri
library(grid)         #metin ve tablo ozellikleri


#burada dmso dışındaki bes tedavi grubu var
treatments_only <- c("SOR", "ALPHA", "BETA", "S-ALPHA", "S-BETA")

ann_col <- data.frame(
  Cell_Line = rep(c("Huh7", "Mahlavu"), each = 5),   #heatmap sütun anotasyonları
  Treatment = rep(treatments_only, times = 2),       #tedavi listesi iki kez tekrarlanıyor
  row.names = c(paste0("H-", treatments_only), paste0("M-", treatments_only))
)    #raw names adlarını ekliyor

# Seçilen gen kümesi için eşleşik DMSO kontrolüne göre log2FC matrisi oluşturur
build_lfc <- function(vst_m, genes) {
  sapply(rownames(ann_col), function(s) {       #burasında doğru deney grubunu doğru kontrol grubuyla eşleşmesini sağlıyor
    ctrl <- ifelse(startsWith(s, "H-"), "H-DMSO", "M-DMSO")
    vst_m[genes, s] - vst_m[genes, ctrl]
  })
}


#### 1. tximport, DESeq2 ve VST Normalizasyonu ####
vst_file <- "Kallisto_Normalized_VST_Matrix_12Samples.csv"

if (!file.exists(vst_file)) {
  samples_df <- data.frame(
    CellType  = factor(rep(c("H", "M"), each = 6), levels = c("H", "M")),
    Treatment = factor(rep(c("DMSO", "SOR", "ALPHA", "S_ALPHA", "BETA", "S_BETA"), 2)),
    row.names = c("H-DMSO", "H-SOR", "H-ALPHA", "H-S-ALPHA", "H-BETA", "H-S-BETA",
                  "M-DMSO", "M-SOR", "M-ALPHA", "M-S-ALPHA", "M-BETA", "M-S-BETA")
  )

#her numunenin abundance.tsv yolunu, numune adlarıyla isimlendirilmiş vektör yapar
  files <- setNames(
    file.path("Kallisto_Quant", rownames(samples_df), "abundance.tsv"),
    rownames(samples_df)
  )
  stopifnot(all(file.exists(files)), file.exists("tx2gene.tsv"))
  
  tx2gene <- read.delim("tx2gene.tsv", header = FALSE, col.names = c("TXNAME", "GENEID"))
  txi     <- tximport(files, type = "kallisto", tx2gene = tx2gene, ignoreTxVersion = TRUE)
  #burada da tximport nesnesinden deseq2 veri setini yani hücre tipi ve tedavi yöntemini birleştirir
  dds <- DESeqDataSetFromTximport(txi, colData = samples_df, design = ~ CellType + Treatment)
#toplam sayımı ondan az olan genleri eler ardın da deseq i çalıştırır.
  dds <- DESeq(dds[rowSums(counts(dds)) >= 10, ])

#varyans sabitleyici dönüşüm vst ile blind= false tasarım bilgisini kullanır
  vst_mat <- assay(vst(dds, blind = FALSE))
#sonraki hesaplamalarda çalıştırmamak için diske yazar
  write.csv(vst_mat, vst_file)
} else {
  vst_mat <- as.matrix(read.csv(vst_file, row.names = 1, check.names = FALSE))
}


#### 2. Hücre Hattına Özel DEG Seçimi ve Özet PNG Tablosu ####

#numuneler arasında standard sapması 0.1den büyük yani değişken genleri tutar
vst_active <- vst_mat[apply(vst_mat, 1, sd) > 0.1, ]
#bu genler için her tedavinin kendi dmso suna göre log2fc matrisi
lfc_all    <- build_lfc(vst_active, rownames(vst_active))


#dmso dışındaki numuneler için (on adet) deg listesini cıkarır
deg_list <- lapply(rownames(ann_col), function(s) {
  is_H   <- startsWith(s, "H-")
#burada huh için mutlak değeri 2 mahlavu için de 1.5 tan buyuk eşit olanları kaydediyor.
  cutoff <- ifelse(is_H, 2.0, 1.5)
  lfc    <- lfc_all[, s]
#ampirik p kısmında ise log2fc z skoruna çeviriyor normal dağılıma göre iki yönlü p ortaya çıkarıyor
#dağılımın uc degerlerini buluyor #replikat yoksa klasik bir yaklaşımdır
  p_emp  <- 2 * pnorm(-abs(as.numeric(scale(lfc))))

#burada hem eşiği hem de p<0.01 olan genlerin indeksleri
  idx    <- which(abs(lfc) >= cutoff & p_emp < 0.01)
  
  data.frame(
    Cell        = ifelse(is_H, "Huh7", "Mahlavu"),
    Treatment   = sub("^[HM]-", "", s),
    Gene        = rownames(vst_active)[idx],
    log2FC      = round(lfc[idx], 3),
    Empirical_p = signif(p_emp[idx], 3),
    Regulation  = ifelse(lfc[idx] > 0, "Up", "Down"),
    stringsAsFactors = FALSE
  )
}) %>% bind_rows()
#  hücre x tedavi bazında yuakrı aşağı ve toplam deg sayılarını belirler
deg_summary <- deg_list %>%
  group_by(Cell, Treatment) %>%
  summarise(
    `#Up DEGs`    = sum(Regulation == "Up"),
    `#Down DEGs`  = sum(Regulation == "Down"),
    `#Total DEGs` = n(),
    .groups = "drop"
  )

write.csv(deg_list,    "Kallisto_All_CustomCutoffs_Genes_List.csv",  row.names = FALSE)
write.csv(deg_summary, "Kallisto_Summary_CustomCutoffs_Table.csv", row.names = FALSE)

# Özet Tablo Görseli (Kesilme olmadan otomatik genişlik/yükseklik)
tbl_theme <- ttheme_minimal(
  core    = list(fg_params = list(fontsize = 11), padding = unit(c(8, 6), "mm")),
  colhead = list(fg_params = list(fontsize = 11, fontface = "bold"),
                 bg_params = list(fill = "#E5E7EB"), padding = unit(c(8, 7), "mm"))
)
tbl_grob   <- tableGrob(deg_summary, rows = NULL, theme = tbl_theme)
title_grob <- textGrob("Kallisto + tximport — DEG Summary Table (Huh7 & Mahlavu)",
                       gp = gpar(fontsize = 13, fontface = "bold"))
final_tbl  <- arrangeGrob(title_grob, tbl_grob, heights = unit.c(unit(0.7, "in"), sum(tbl_grob$heights)))

ggsave(
  "Kallisto_DEG_Summary_Table.png",
  plot   = final_tbl,
  width  = convertWidth(sum(tbl_grob$widths), "in", valueOnly = TRUE) + 0.8,
  height = convertHeight(sum(tbl_grob$heights), "in", valueOnly = TRUE) + 1.0,
  units  = "in", dpi = 300, bg = "white"
)


#### 3. En Etkili 50 Gen Seçimi ve 3 Yanıt Grubuna Sınıflandırma ####
deg_pool <- unique(deg_list$Gene)
lfc_pool <- lfc_all[deg_pool, ]

top50_df <- data.frame(
  Gene      = deg_pool,
    
#burada h ve m hattı için en buyuk mutlak degere sahip log2fc degerlerini secer
#burada 1-5 ilk bes sutunken 6-10 da aynı şekilde sutunaralıgını ifade eder.

    
  Max_Abs_H = round(apply(abs(lfc_pool[, 1:5]),  1, max), 3),
  Max_Abs_M = round(apply(abs(lfc_pool[, 6:10]), 1, max), 3),

# on tedavı boyunca log2fc varyansı
  var_lfc   = apply(lfc_pool, 1, var),
#burada da deg pool yapıyor yani gen kaç numunede deg çıktı
  n_sig     = as.numeric(table(factor(deg_list$Gene, levels = deg_pool))),
#gen huh7 ve mahlavuda deg listesinde var mı kontrol eder
  Sig_in_H  = deg_pool %in% deg_list$Gene[deg_list$Cell == "Huh7"],
  Sig_in_M  = deg_pool %in% deg_list$Gene[deg_list$Cell == "Mahlavu"],
  stringsAsFactors = FALSE
) %>%

#aşağda da etki skoru var burada en buyuk degisimi varyansı 0.5 x onemli olma sayısını hesaba katar
#her biri  z skoruna cevrilerek aynı olcege getiriliyormus
  mutate(
    impact_score = scale(pmax(Max_Abs_H, Max_Abs_M))[, 1] + scale(var_lfc)[, 1] + 0.5 * scale(n_sig)[, 1],
#iki hucrede de deg yada iki hucrede de guclu >=1.5 ise ortak      
    Group = case_when(
      (Sig_in_H & Sig_in_M) | (Max_Abs_H >= 1.5 & Max_Abs_M >= 1.5) ~ "Shared_Both_Cells",
        # degilse ve huh7 etkisi daha buyukse huh7 ye ozgu
      Max_Abs_H >= Max_Abs_M                                        ~ "Huh7_Dominant",
      TRUE                                                          ~ "Mahlavu_Dominant"
#geri kalan da mahlavuya ozgu oluyor ust satıra gore
    )
  ) %>%
  arrange(desc(impact_score)) %>%
  slice_head(n = 50)    #elli tane geni slice ediyor

write.csv(top50_df, "Kallisto_Top50_3Groups_Classification.csv", row.names = FALSE)

for (g in unique(top50_df$Group)) {
  writeLines(paste(top50_df$Gene[top50_df$Group == g], collapse = " "),
             paste0("Kallisto_Top50_", g, ".txt"))
}


#### 4. Heatmap Görselleştirmeleri (Tüm DEG & Bölünmüş Top 50) ####
hm_common <- list(
  annotation_col = ann_col,
  cluster_cols   = FALSE,
  gaps_col       = 5,
  show_rownames  = TRUE,
  border_color   = "grey92",
  color          = colorRampPalette(c("#2166AC", "#F7F7F7", "#B2182B"))(100),
  breaks         = seq(-3, 3, length.out = 101)
)

# 4A. Tüm Anlamlı DEG'ler (Gen İsimleri Görünür)
hm_all <- do.call(pheatmap, c(list(
  mat          = lfc_pool,
  fontsize_row = 6.5,
  width        = 8.5,
  height       = max(10, length(deg_pool) * 0.16),
  main         = "All DEGs (log2FC vs Matched DMSO Control)",
  filename     = "Kallisto_Clean_Treatment_Heatmap_with_Genes.png"
), hm_common))

writeLines(paste(deg_pool[hm_all$tree_row$order], collapse = " "),
           "Kallisto_Heatmap_Ordered_Genes.txt")

# 4B. En Etkili 50 Gen (3 Yanıt Grubuna Yatay Bölünmüş)
group_order <- c("Shared_Both_Cells", "Huh7_Dominant", "Mahlavu_Dominant")
ordered_50  <- unlist(lapply(group_order, function(g) {
  sub_g <- top50_df$Gene[top50_df$Group == g]
  if (length(sub_g) > 2) sub_g[hclust(dist(lfc_pool[sub_g, ]))$order] else sub_g
}))

class_50 <- top50_df[match(ordered_50, top50_df$Gene), ]
ann_row  <- data.frame(
  Response_Pattern = recode(
    class_50$Group,
    "Shared_Both_Cells" = "Shared (Huh7 & Mahlavu)",
    "Huh7_Dominant"     = "Huh7-Dominant",
    "Mahlavu_Dominant"  = "Mahlavu-Dominant"
  ),
  row.names = ordered_50
)

ann_colors <- list(
  Cell_Line = c("Huh7" = "#2B5C8F", "Mahlavu" = "#8C3B2B"),
  Treatment = c("SOR" = "#64748B", "ALPHA" = "#3B82F6", "BETA" = "#10B981",
                "S-ALPHA" = "#1D4ED8", "S-BETA" = "#047857"),
  Response_Pattern = c("Shared (Huh7 & Mahlavu)" = "#4B5563",
                       "Huh7-Dominant" = "#60A5FA",
                       "Mahlavu-Dominant" = "#F87171")
)

counts_g <- table(factor(class_50$Group, levels = group_order))
active_g <- counts_g[counts_g > 0]
gaps_r   <- if (length(active_g) > 1) cumsum(active_g)[-length(active_g)] else NULL

do.call(pheatmap, c(list(
  mat               = lfc_pool[ordered_50, ],
  annotation_row    = ann_row,
  annotation_colors = ann_colors,
  cluster_rows      = FALSE,
  gaps_row          = gaps_r,
  fontsize_row      = 8.5,
  fontsize_col      = 10,
  width             = 9.5,
  height            = 11.5,
  main              = "Top 50 DEGs Stratified by Cell-Line Response Pattern",
  filename          = "Kallisto_Top50_3Groups_Split_Heatmap.png"
), hm_common))

cat("Pipeline tamamlandı. Tüm PNG, CSV ve TXT dosyaları çalışma dizinine kaydedildi.\n")

#son simdilik tekrardan elıme sasglık

