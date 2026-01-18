
## qq = multiple genes analysis
## qn = single gene analysis

# Before deploying to shinyapps.io:
# library(BiocManager)
## options(BIOCONDUCTOR_CONFIG_FILE = "/home/idit/Insync/idit.bloch@mail.huji.ac.il/Google Drive/Code/CladeOScope/config.yaml")
# options(repos = BiocManager::repositories())
# options(rsconnect.max.bundle.size=3145728000)

## Updated 07/2024
## Added all 12 clades annotation in heatmaps
## (all 17 clades except for Eukaryota, Chordata, Ecdysozoa, Fungi, Viridiplantae)

## Updated 20072023:
## Enabled Multiple Genes Analysis! but just heatmaps

## Updated 16052023:
## Gene names fixes + removed 18 genes, upon GeneCards request

## Updated on end of 01/2023 by Idit:
## - Non conserved genes:
##  Genes that are considered as "non-conserved" (less than 90% of the species have > 40 BLAST bitscore)
##  in some of the clades, used to have wrong lists of co-evolved genes in those clades. 
##  Now they have co-evolved lists only in the clades where they are conserved, and show "NA"s in the others.
## - Dealed Genes with "/", They used to cause an ugly "red" error
##  "CNK3/IPCEF1", "UNQ5830/PRO19650/PRO19816", "UNQ9370/PRO34162"
## - More readable heatmaps for > 75 co-evolved genes (set heights). Added height here: iheatmaprOutput("default_cor_map_qn", height = "100%") 
##   to solve the problem of the placement of the Barcode/Corr radio buttons
## Improved performance! 
##   Removed some unneeded libraries, changed as.matrix(fread) to read_tsv_arrow, 
##   converting to as.matrix() only part of the LPP, just before calling main_heatmap()
## Small changed to user guide PDF

## Updated on 28122022 by Idit:
## Fixed the 0 and self score bugs 
## + NOT creating top 100 co-evolved lists for genes that are not conserved in ALL clades (removed 243 genes)
## + removed 6 aliases of GeneCards)-> re-created all gene score files  


## Updated on 11122022 by Idit:
## For correct mapping to GeneCards: 
## Removed 198 "genes" (150 unmapped uniprot_ids, 47 unmapped ENSGs and one:
##   "A4D2G3" that was a duplicate - already another protein was mapped to the gene "OR2A25" with almost identical sequence.. )
## 44 Gene names were changed to a new name - upon GeneCards mapping (37 ENSGs, 7 uniprot_ids)
## Change tag of Google Analytics - for the new site on shinyapps.io

## Updated on 102022 by Idit:
## binned the gene score files - 10 genes per file (because of limit of 6000 files in shinyapps.io)
## using "Data/gene_bin_details.csv"

## Updated on 062022 by Idit:
## Changed the NPP & LPP matrix and also the clades json - to Unified_072020_classic_1905_species
## Added colored clades annotation above LPP heatmap (both in interactive heatmap and for downloaded png/pdf heatmap)
## - but only for main clades: "Mammalia", "Other Chordata", "Other Metazoa", "Fungi", "Viridiplantae"
## Added text ("June 2022..") to "About" tab
## Updated lab site link
## Updated paralogs pop-up text ("A paralog-filtered gene set is provided..")
## Hided the “Single Gene Analysis” title and made the “Insert gene of interest:” larger
## Updated the palarogs dataset - downloaded on 07/06/2022 from Ensembl and HomoloGene. Could not find it in GeneCards
## Fixed title of filtered genes list (download_filt_qq, download_filt_qn) - was user_query()[2] instead of user_query()[[2]]
## Changed coloring of barcode heatmap to be from 0..1 (zmin=0, zmax=1) instead of relative to clades values
## Added pop up for accepting cookies and google-analytics.html script for collecting data for Google Analytics
## Downloaded heatmap 
## - Fixed bug PNG/PDF (both in correlation and barcode heatmaps)
## - Fixed problem with clades with problematic quantiles 
##    Case1: quantile is NA (e.g. gene AR in Stramenopiles) -> draw all white heatmap
##    Case2: quantile 0.05== quantile 0.95 (e.g. gene AR in Viridiplantae) -> use min, max+0.01 values instead of quantiles
## Updated on 072022 by Idit:
## Added an option for direct link to a gene analysis (/?gene=XXX)
##  and also a direct link to a gene analysis + jump to the heatmaps (/?gene=XXX#per_clade_output)
## Changed “All-clade Gene Scoring” to “Co-evolved Genes in All Clades - for Gene XXX” 
## and “Per-clade Output” to “Per-clade Output - for Gene XXX”
## Changed texts: NPP -> LNPP
## Added texts below the two main titles
## Changed heatmaps title texts
## fixed heatmaps "popify" sides to correct side (right/left) upon switch_heatmaps
## Fixed left heatmap popify that was disappearing in certain displays (set z-index:10)
## Fixed heatmaps colorgrid positioning (was opverlapping the gene names)
##---------------------------------------------------------------

## updated on 25042021 for citation ##
## updated on 0101 2020 ####
## uploaded on 161219 ######
## replaced navyblue color in barcodes
## fixed heatmap download swap
## fixed heatmap title swaps 
## 081219 - last fixes ##

## fixed heatmap switch location and titles location in heatmaps
## partially fixed the clade pop up text 
## 291119 - hid multiple gene option and changed following title 
## also added a switch for heatmaps
## change heatmap size ratios...
## seems like fixed the table-heatmaps gene probelm (gene lists differed)
## removed rank by clade heatmap - needs to remove also computation
## fixed color to light green
## fixed colum order and added colum coloring
## added colnames rotators, looks terrible; also changed integrated to score
## replaced >100 with "-" as yuval asked
## allowed all clades in qq and qn radiobuttons
## fixed qn dt heatmap color problem
## fixed qn cor and barcode heatmap problems (or so it seems)
## fixed qn heatmap color problem
## fixed qn dt >100 problem
## fixed qn data table size and span
## partially fixed qn data table and clade heatmap
## first version of adding new data 181019
# adding the new computed data 
################################################################################
#in barcode qq fixed colors - now need to choose them right
#190919 - began working towards submission
################################################################################
## Partially fixed the colored annotation probelm

## found a way to indluce >100 in the DT using special JS condition in renderDT
################################################################################
## fixed violin layer ordering so query is upfront in combined and violin options 
## fixed violin legend
## added feature of font size with checkbox 
## completely working heatmap legends 
## partially working heatmap legends 

## fixed grade and cumu terms to score and integrated in all except help and "i" popups 

## all font size
## mid term font size feature

## species score - full download of all the correlated genes
## mid term species score 

## added png pdf switch
## added pdf downloads to all the plots 

## fixed more with rank heatmap
## added rank heatmap
## new version after >100 problem. based on ANR_2A

## reordering top 100 genes temporarily by sum log 

## added rnd sig colors and legend!
## added violin and dots combined in rnd sig 
## added violin option and some graphical changes (not all)
## modifying rnd_sig: adding threshold slider 

################################################################################
## this version began with app of 05.05.19
## on Aug 1st fixed crashing bugs because of XLSX lib
################################################################################

# rm(list = ls())
suppressPackageStartupMessages(library(data.table))
suppressPackageStartupMessages(library(DT))
suppressPackageStartupMessages(library(tidyverse))
suppressPackageStartupMessages(library(ComplexHeatmap))
suppressPackageStartupMessages(library(circlize))
suppressPackageStartupMessages(library(WGCNA))
suppressPackageStartupMessages(library(seriation))
suppressPackageStartupMessages(library(dendextend))
suppressPackageStartupMessages(library(rjson))
# suppressPackageStartupMessages(library(randomcoloR))  
suppressPackageStartupMessages(library(shiny))
suppressPackageStartupMessages(library(shinyjs))
# suppressPackageStartupMessages(library(rvest))
suppressPackageStartupMessages(library(stringr))
# suppressPackageStartupMessages(library(stringi))
suppressPackageStartupMessages(library(shinyBS))
suppressPackageStartupMessages(library(shinycssloaders))
# suppressPackageStartupMessages(library(shinyalert))
suppressPackageStartupMessages(library(iheatmapr))
# suppressPackageStartupMessages(library(plotly))
suppressPackageStartupMessages(library(plyr))
suppressPackageStartupMessages(library(arrow))
suppressPackageStartupMessages(library(visNetwork))
suppressPackageStartupMessages(library(igraph))

min_h_for_small_heatmap <- 220 #450
min_h_for_large_heatmap <- 300
row_h_for_small_heatmap <- 18
row_h_for_large_heatmap <- 22
annotation_size_per_heatmap_length <- data.table(min_l=c(3,seq(11,91,10)),
                                                 max_l=c(seq(10,90,10), 101),
                                                 size=c(seq(0.07, 0.01, -0.01), 0.005, 0.004, 0.003))

correlation_T_for_network <- 0.7

ENRICHR_ADDLIST_URL <- 'https://maayanlab.cloud/Enrichr/addList'

NPP_mat <- read_tsv_arrow(file="Data/Homo_sapiens_NPP_Unified_072020_classic_1905_species_FIXED_ORDER_fixed_ids_052023")
NPP_mat <- as.data.frame(NPP_mat)
rownames(NPP_mat)<-NPP_mat[ ,1]
NPP_mat <- NPP_mat[ ,2:ncol(NPP_mat)]
gene_bin_details <- fread("Data/gene_bin_details.csv")
gene_conservation_dt <- fread("Data/genes_conservation_in_all_clades_052023_19888_genes.csv")

species_dict <- fread("Data/species_dict_for_9606_072020_1905_species_with_NCBI_FIXED_ORDER_082022.csv")
# species_main_clades <- fread("Data/species_main_clades_FIXED_ORDER_082022.csv", strip.white = F)
species_main_clades <- fread("Data/species_13_annotation_clades_FIXED_ORDER_082022.csv", strip.white = F)
species_main_clades[clade==" ", clade:=NA]
main_clade_colors <- unique(species_main_clades[!is.na(clade) ,.(clade, color)])
species_upper_clades <- fread("Data/species_upper_4_annotation_clades_FIXED_ORDER_082022.csv", strip.white = F)
species_upper_clades[clade==" ", clade:=NA]
upper_clade_colors <- unique(species_upper_clades[!is.na(clade) ,.(clade, color)])

clades_json <- fromJSON(file = "Data/clades_Unified_072020_unfilt_1905_species_FIXED_ORDER_18082022_fixed_111886.json")
# "Data/clades_1based_072020_FIXED_ORDER_082022.json") ## upload json file for the clades

relevant_clades<-c("Eukaryota", "Chordata", "Mammalia", "Archelosauria",
                   "Platyhelminthes", "Ecdysozoa", "Nematoda", "Arthropoda",
                   "Fungi", "Ascomycota","Basidiomycota", "Fungi_Incertae_Sedis",
                   "Viridiplantae", "Eudicotyledons", "Liliopsida",
                   "Stramenopiles", "Alveolata")

# all_color_vec contains the clade "Actinopterygii", that was added only for heatmap clades annotation
all_color_vec<-c(Eukaryota = "grey9", Chordata = "#CAB2D6", Mammalia = "#ff0000", 
                 Archelosauria = "#3875db", Actinopterygii = "#d1eeee",
                 Platyhelminthes = "#f11eec", 
                 Ecdysozoa = "#8968cd", #"purple4", 
                 Nematoda = "#000082", Arthropoda = "#65ffff", 
                 Fungi = "#E6AB02", 
                 Ascomycota = "#ffec00", Basidiomycota = "#9b0000",
                 Fungi_Incertae_Sedis = "#F781BF",
                 Viridiplantae = "darkslategray", 
                 Eudicotyledons = "#00c200", Liliopsida = "#bdff00", 
                 Stramenopiles = "#ff9a00", Alveolata = "#8700a1")
colors_for_analyses <- c(Eukaryota = "grey9", Chordata = "#CAB2D6", Mammalia = "#ff0000", 
                         Archelosauria = "#3875db", 
                         Platyhelminthes = "#f11eec", 
                         Ecdysozoa = "#5a3e76", #"purple4", 
                         Nematoda = "#000082", Arthropoda = "#65ffff", 
                         Fungi = "#E6AB02", 
                         Ascomycota = "#ffec00", Basidiomycota = "#9b0000",
                         Fungi_Incertae_Sedis = "#F781BF",
                         Viridiplantae = "darkslategray", 
                         Eudicotyledons = "#00c200", Liliopsida = "#bdff00", 
                         Stramenopiles = "#ff9a00", Alveolata = "#8700a1")

#fread("Data/color_vec_17clades.csv") ## fix this 
# all_color_vec<-all_color_vec[[1]]
# color_list<-list(Clade=c(all_color_vec))
# names(color_list[[1]])<-relevant_clades

###############################################################
# Declarations for the random significance part:
# clades_for_random<-c("Eukaryota","Mammalia","Chordata","Fungi","Viridiplantae","Alveolata")
clades_for_random<-relevant_clades
# c("Eukaryota", "Chordata", "Mammalia", "Metazoa_Non_Chordata", 
#   "Alveolata", "Fungi", "Viridiplantae", "Non_Metazoa")
random_nice_clade_names <- relevant_clades
# c("Eukaryota", "Chordata", "Mammalia", "Metazoa Non Chordata", 
#   "Alveolata", "Fungi", "Viridiplantae", "Non Metazoa")
names(random_nice_clade_names) <- clades_for_random
# random_clade_colors<- c(Eukaryota = "#F781BF", Chordata = "#3875db",
#                        Mammalia = "#ff0000",
#                        Metazoa_Non_Chordata =  "#bdff00",#"#65ffff"# TBD try one of: "#bdff00", "#9b0000"
#                        Alveolata = "#8700a1", Fungi = "#ffec00", Viridiplantae = "#00c200",
#                        Non_Metazoa = "#ff9a00")
# random_clade_colors<-all_color_vec
# random_clade_colors<-c(Eukaryota = "#f11eec", Chordata = "#3875db", Mammalia = "#ff0000",
#                        Metazoa_Non_Chordata = "#ff9a00", Non_Metazoa = "#00c200")
random_clade_species <- readRDS("Data/all_clades_for_random_Unified_072020_1905_species.rds")
significance_min_genes_T <- 3

cluster_score<-function(clade_cor_mat,height_filt){
  
  clade_dist_mat<-as.dist((1- clade_cor_mat)) ## this has to be coordinated with the other calculations of dist!!!
  rnd_hclust<-hclust(clade_dist_mat, method ="complete")
  ord_rnd_hclust<-reorder(rnd_hclust,clade_dist_mat,method = "OLO")
  Clust_S<-0
  cut_vec<-cutree(ord_rnd_hclust,h=height_filt)
  Ncluster<-max(cut_vec)
  count_matrix<-matrix(ncol=Ncluster,nrow=1)
  colnames(count_matrix)<-c(1:Ncluster)
  for(j in 1:ncol(count_matrix)){
    # count_matrix[1,j]<-(length(which(meltedcut$value==j)))
    count_matrix[1,j]<-(length(which(cut_vec==j)))
  }
  quad_matrix<-count_matrix^2
  clust_sum<-sum(quad_matrix)
  Clust_S<-((clust_sum)/Ncluster)
  return(Clust_S)
}
KrebsG<-c("ACLY", "ACO1", "ACO2", "CS", 
          "DLAT", "DLD", "DLST", "FH", "IDH1", 
          "IDH2", "IDH3A", "IDH3B", "IDH3G", 
          "MDH1", "MDH2", "OGDH", "OGDHL", 
          "PC", "PCK1", "PCK2", "PDHA1", "PDHA2", 
          "PDHB", "SDHA", "SDHB", "SDHC", "SDHD", 
          "SUCLA2", "SUCLG1", "SUCLG2")
Ginterest_dot_size<-0.8
cycles<-1000
height_filt<-0.2
cycle_count<-(cycles/2)
mid_index<-c(1:(length(clades_for_random))) 
for(i in 1:length(clades_for_random)){ 
  mid_index[i]<-cycle_count
  cycle_count<-(cycle_count)+(cycles)
}

## these 2 files are pre calculated random sets, ### 1000 ### sets; note the cycles
rnd_sig_db<-fread(file="Data/complete_rnd_sig_db_3_to_50_17_clades.csv") #"Data/complete_02_rnd_sig_db.csv")
rnd_sig_db_51<-fread(file="Data/complete_rnd_sig_db_51_to_100_17_clades.csv") #"Data/complete_02_51_rnd_sig_db.csv")
# Add the columns Color,Size,Alpha,Fill
rnd_sig_db <- merge(rnd_sig_db, data.table(Clade=names(colors_for_analyses),
                                           Color=colors_for_analyses), all.x = T)
rnd_sig_db[ ,Size:=0.8]
rnd_sig_db[ ,Alpha:=0.5]
rnd_sig_db$Fill <- rnd_sig_db$Color
setcolorder(rnd_sig_db, neworder = c(1:12, 14:17,13))
rnd_sig_db_51 <- merge(rnd_sig_db_51, data.table(Clade=names(colors_for_analyses),
                                                 Color=colors_for_analyses), all.x = T)
rnd_sig_db_51[ ,Size:=0.8]
rnd_sig_db_51[ ,Alpha:=0.5]
rnd_sig_db_51$Fill <- rnd_sig_db_51$Color
setcolorder(rnd_sig_db_51, neworder = c(1:12, 14:17,13))

####### End of random significance declarations #####################

# GC_paralogs<-fread(file="Data/gene_cards_paralogs_121218.csv")
GC_paralogs<-fread(file="Data/ensembl_and_homologene_paralogs_07062022_NPP_genes_fixed_052023.csv")

norm_length_mat<-read_tsv_arrow("Data/Homo_sapiens_NPP_Unified_072020_LPP_1905_species_FIXED_ORDER_fixed_ids_052023")
norm_length_mat<- as.data.frame(norm_length_mat)
rownames(norm_length_mat) <- norm_length_mat[ ,1]
norm_length_mat<- norm_length_mat[ ,2:ncol(norm_length_mat)]

home_tab_panel <- 
  tabPanel("Home",
           fluidRow(
             h2("Welcome to CladeOScope-GSA!",style="color:black;", style="text-align:center;"),
             h3("CladeOScope is an interactive web application for co-evolution analysis of human genes.",style="text-align:center;"),
             h4("If you are not yet familiar with the application, it is highly recommended to begin with the user guide in 'Help' tab.",style="text-align:center;"),
             fluidRow(
               br(),
               actionButton("skip_to_analyze","Get Started!"),
               #actionButton("skip_to_help","Help me"),
               br(),br(),br(),br(),br(),br(),br(),br(),br(),br(),br()
             ),
             hr(),
             h6(HTML("All rights reserved to the ","<a href='https://www.tabach-lab.com' target='_blank'>Tabach lab.</a>"),style="text-align:center;"),
             h6("Developed by Tomer Tsaban, Dana Sherill-Rofe and Idit Bloch of the Tabach lab. Maintained by Idit Bloch",style="text-align:center;")
             #tags$img(src="http://www.huji.ac.il/logo/HUJI_LogoEng_hor.jpg")
             #h3("The app was developed by ",style="text-align:center;")
           )
  )
help_tab_panel <- 
  tabPanel("Help",
           fluidPage(
             fluidRow(column(10, offset = 1,
                             tags$iframe(style="height:600px; width:100%", src="CladeOScope_User_Guide.pdf")
                             #withSpinner(slickROutput("slickr", width="1280px",height = "720px"))
             ))),
           hr(),
           h6(HTML("All rights reserved to the ","<a href='https://www.tabach-lab.com' target='_blank'>Tabach lab.</a>"),style="text-align:center;"),
           h6("Developed by Tomer Tsaban, Dana Sherill-Rofe and Idit Bloch of the Tabach lab. Maintained by Idit Bloch",style="text-align:center;")
  )

#---- analyze tabPanel
analyze_tab_panel <- 
  tabPanel("Analyze",
           fluidRow(column(12,
                           radioButtons("anlz_type","",inline = T,selected = "qn",
                                        c("Single Gene Analysis"="qn",
                                          "Multiple Gene Analysis"="qq"
                                        )
                           ),
                           conditionalPanel(condition="input.anlz_type=='qq'",
                                            br(),
                                            # Uncomment if multiple genes analysis is enabled
                                            fluidRow(
                                              column(4, offset = 4,
                                                     h2("Insert gene set of interest: ",style="text-align:center;"),
                                                     h5("Use valid HGNC symbols without quotemarks",style="color:black;text-align:center;"),
                                                     textInput("user_genes_qq","",placeholder = "e.g. BRCA1, BRCA2, TP53...", 
                                                               width = "400px"),
                                                     
                                                     hidden(actionButton("pop_paralog_attention_modal_qq","Modal attention"))
                                              )
                                            ),
                                            br(),
                                            conditionalPanel(condition="input.user_genes_qq!=''",
                                                             h4((textOutput("valid_input_qq_red")),style="color:red;text-align:center;"),
                                                             h4(textOutput("valid_input_qq_green"),style="color:green;text-align:center;")
                                            ),
                                            
                                            #hidden(div(id="bla2",h4(textOutput("valid_input_qq"),style="color:red;text-align:center;"))),
                                            #hidden(div(id="bla1",h4(textOutput("valid_input_qq"),style="color:green;text-align:center;")))),
                                            conditionalPanel(condition="output.valid_input_qq_green=='Your query is valid.' || output.valid_input_qq_green=='You updated your query. please press Submit again'",
                                                             h5("After submission, computation may take a few seconds to begin",style="color:green;text-align:center;"),
                                                             br(),
                                                             actionButton("btn_submit_qq","Submit")
                                                             
                                            ),
                                            conditionalPanel(condition = "input.btn_submit_qq>0 && output.valid_input_qq_green=='Your query is valid.'",
                                                             
                                                             #conditionalPanel(condition = "length(input$user_genes)==1",
                                                             
                                                             #tags$div(class="def_anlz_h3",h2("General")),
                                                             
                                                             # column(5,#offset = 3,
                                                             #        div(
                                                             #          div(style = "float:left;", h4(textOutput("user_query_headline_qq"))),
                                                             #          div(actionButton("enrichr_button_qq", span("Analyse in ", span(style="letter-spacing: 0.1em;","En",span("rich", .noWS = c("after", "before"), style="color:red;"),"r")),
                                                             #                           style="font-size:14px; border:1px solid #999; border-radius: 2px; position: relative;"))
                                                             #        ),
                                                             #        div(withSpinner(verbatimTextOutput("default_user_genes_qq"))),
                                                             #        hr(),
                                                             #        h4(textOutput("query_length_qq")), 
                                                             #        #tags$a(href="https://www.genecards.org/","By 'GeneCards'",target="_blank"),
                                                             #        withSpinner(verbatimTextOutput("default_analyzed_query_qq")),
                                                             #        #hr(),
                                                             #        #h4("Full paralog list (By GeneCards)"),
                                                             #        #withSpinner(DT::dataTableOutput("deb_tab_filt_user_query_qq"),size=0.5),
                                                             #        #hr(),
                                                             #        actionButton("pop_result_tab_qq","Gene List Including Paralogs"),
                                                             #        downloadButton("download_filt_qq","Download Filtered List")
                                                             # )
                                                             hr(style="border:solid 3px;"),
                                                             fluidRow(column(10,offset = 1,
                                                                             tags$div(class="def_anlz_h3",h2(id="default_heatmaps_h3","Per-Clade Output for Query Genes")),
                                                                             tags$div(h4(style = "text-align:left;  line-height: 1.5; margin: 0 auto; padding-bottom: 2%;",
                                                                                         "These graphs show the query genes as phylogenetic profiles, in a correlation heatmap, and in a co-evolution network.",
                                                                                         "For the heatmaps, you can select the represented clade.",
                                                                                         "For simplicity, the Length Normalized Phylogenetic Profiles heatmap represents phylogenetic profiles. Each column represents a species, and each row a gene.",
                                                                                         "The species are arranged from the closest to humans on the left, to the more distant species on the right.",
                                                                                         "Darker blue = more conserved gene. The correlation heatmap represents the Pearson correlation scores of the normalized phylogenetic profiles of the genes. Darker red = higher correlation.",
                                                                                         "In the network, every correlation above 0.7 in any of 17 clades is represented by an edge connecting the nodes (i.e. genes).")))
                                                             ),
                                                             fluidRow(style="height:100px;",
                                                                      br(),
                                                                      column(10, offset = 1,
                                                                             radioButtons("default_clade_qq", "Pick a clade",inline = T,
                                                                                          c(relevant_clades)
                                                                             ))
                                                             ),
                                                             
                                                             # column(12, style="padding-left:50px; padding-right:50px;",
                                                             fluidRow(style="padding-left:50px; padding-right:50px;",
                                                                      # Large heatmap of qq (multiple genes analysis)
                                                                      # column(9, style = "height = '100%';",
                                                                      column(9,
                                                                             h4("Length Normalized Phylogenetic Profiles: Gene by Species",
                                                                                style="font-size:17px; text-align:center; font-weight:bold;",
                                                                                popify(icon("info-circle"),
                                                                                       title = "Length Normalized Phylogenetic Profiles: Gene by Species",
                                                                                       content = paste0("This heatmap shows the phylogenetic profiles of the output genes\\. ",
                                                                                                        "The genes are clustered by their correlation pattern\\, which is presented in the dendrogram on the leftmost side of the heatmap\\. ",
                                                                                                        "Each row corresponds to a gene\\, and each column to a species\\. ",
                                                                                                        "Each pixel depicts \\'Evolutionary Conservation\\' score of gene Y in species X\\. ",
                                                                                                        "Colors illustrate the conservation values\\, darker \\(blue\\) means higher value\\. ",
                                                                                                        "Hovering the mouse over a pixel\\, will present the cell\\'s value\\, Y axis gene \\(row\\) and X axis species \\(column\\)\\. ", 
                                                                                                        "Additional manipulation options are available via the toolbar at the top of the heatmap\\. "),
                                                                                       placement = "left",trigger = "click")#,options=list(container="body"))
                                                                             ), # h4
                                                                             div(img(src="multiple_gene_ht_legends_horiz.svg"), style = "text-align: center;"),
                                                                             withSpinner(iheatmaprOutput("default_bar_map_qq", height = "100%")),
                                                                             tags$div(id="non_conserved_comment_qq", style = "color:red;  text-align:center;",
                                                                                      h4("Marked in red are genes that are not conserved in 90% or more of this clade's species."),
                                                                                      h4("Note that these genes will not appear in the correlation matrix.")),
                                                                             actionButton("pop_barmap_qq","Modify and Download Plot")
                                                                      ), # column 9
                                                                      column(3, style = "height = '100%'",
                                                                             # Small heatmap of qq (multiple genes analysis)
                                                                             h4("Correlation of Normalized Phylogenetic Profiles",
                                                                                style="font-size:17px; text-align:center; font-weight:bold;",
                                                                                popify(icon("info-circle"),
                                                                                       title = "Correlation of Normalized Phylogenetic Profiles",
                                                                                       content = paste0("This heatmap shows the correlations between ",
                                                                                                        "the phylogenetic profiles of the output genes\\. ",
                                                                                                        "The genes are clustered by their correlation pattern\\, ", 
                                                                                                        "which is presented in the dendrogram ",
                                                                                                        "both in the upper and leftmost sides of the heatmap\\. ",
                                                                                                        #"\n",      
                                                                                                        "Hovering the mouse over a pixel\\, ",
                                                                                                        "will present the cell\\'s value\\, ", 
                                                                                                        "X axis gene \\(column\\) and Y axis gene \\(row\\) comparison\\. ",
                                                                                                        "Additional manipulation options are available via the toolbar at the top of the heatmap. "),
                                                                                       placement = "left",trigger = "click",options=list(container="body"))
                                                                             ),
                                                                             div(img(src="corr_legend_horiz.svg"), style = "text-align: center;"),
                                                                             br(),
                                                                             withSpinner(iheatmaprOutput("default_cor_map_qq", height = "100%"))
                                                                      ), # column 4
                                                                      # fluidRow(
                                                                      #   column(10,
                                                                      #          withSpinner(iheatmaprOutput("default_bar_map_qq", height = "100%"))
                                                                      #   ),
                                                                      #   column(2,
                                                                      #          div(img(src = "multiple_gene_ht_legends.svg"), style = "margin-top: 50px;")
                                                                      #          # div(style="float:right", img(src = "clades_annotation.png", align = "right"))
                                                                      #   )
                                                                      # ), # fluidRow
                                                                      # fluidRow(
                                                                      #   column(10, offset = 1,
                                                                      #          
                                                                      #   )
                                                                      # ) # fluidRow
                                                                      # ), ## close column 9 - large heatmap
                                                             ), # fluidRow
                                                             hr(),
                                                             fluidRow(
                                                               column(10, offset=1, style = "height = '100%'",
                                                                      tags$div(class="def_anlz_h3",h2("Query Genes Co-evolution Network")),
                                                                      tags$div(h4(style = "text-align:left;  line-height: 1.5; margin: 0 auto; padding-bottom: 2%;",
                                                                                  "An interactive network representing the co-evolution of the query genes. ",
                                                                                  "The network form can indicate if the gene set is co-evolved and if it is divided into subsets. ",
                                                                                  "Each node is a gene, each edge is a correlation higher than 0.7 between the phylogenetic profiles of the connected genes. ",
                                                                                  "The color of the edge marks the clade in which they are co-evolved. ",
                                                                                  "Mouse scroll to zoom in/out the network and click an edge to see the clade from which it is derived."
                                                                      )),
                                                                      # style="font-size:17px; text-align:center; font-weight:bold;",
                                                                      # popify(icon("info-circle"),
                                                                      #        title = "Query Genes Co-evolution Network",
                                                                      #        content = paste0("A network representation of the co-evolution of the query gene set. ",
                                                                      #                         "The network form can indicate if the gene set is (a) co-evolved; and (b) if it is divided into subsets. ",
                                                                      #                         "Each node is a gene, each edge is a correlation higher than 0.7 between the phylogenetic profiles of the connected genes. ",
                                                                      #                         "The color of the edge is the clade in which they are co-evolved. ",
                                                                      #                         "Mouse over the edge to see the clade from which it is derived."),
                                                                      #        placement = "left",trigger = "click", options=list(container="body"))
                                                                      # ),
                                                                     visNetworkOutput("genes_network", width = "100%", height = "450px"),
                                                                     br(),
                                                                     downloadButton("download_network_edges","Download Network Edges (CSV)")
                                                              ) # column 10
                                                              #downloadButton("download_cormap","Download"),
                                                            ), # fluidRow
                                                             
                                                             # fluidRow(style="height:50px;",
                                                             #          column(3,offset=3,
                                                             #                 actionButton("pop_barmap_qq","Modify and Download Plot")
                                                             #                 
                                                             #          )
                                                             # ), # close fluidRow
                                                             hr(style="border:solid 3px;"),
                                                             #actionButton("btn_rnd_sig","Calculate 'Random Significance'"),
                                                             fluidRow(
                                                               column(4, offset = 4, style = "text-align: center;",
                                                                      checkboxInput(inputId="checkbox_rnd_sig", label = "Calculate Random Significance?", 
                                                                                    value = F),
                                                                      # radioButtons("radio_rnd_sig","Calculate Random Significance?",
                                                                      #              c("Don't calculate"="stop_rnd_sig",
                                                                      #                "Calculate"="do_rnd_sig")),
                                                                      br()
                                                               )
                                                             ),
                                                             conditionalPanel(condition = "input.checkbox_rnd_sig==1",
                                                                              fluidRow(
                                                                                column(10,offset = 1,
                                                                                       tags$div(class="def_anlz_h3",h2(id="default_rnd_sig_h3","Query Comparison to Random Sets of Equal Size")),
                                                                                       tags$div(h4(style = "text-align:left;  line-height: 1.5; margin: 0 auto; padding-bottom: 2%;",
                                                                                                   p("* This analysis is more relevant for larger query gene sets. We recommend n > 6."),
                                                                                                   "This plot demonstrates how significantly co-evolved the query gene set is in all 17 clades,",
                                                                                                   "in comparison to thousands of random sets of the same size, and to the Krebs cycle gene set.",
                                                                                                   "Each dot represents a set of random genes, colored by the clade in which the set was examined.",
                                                                                                   "The results can be presented as scatter plots, violins, or both.",
                                                                                                   # TBD: explanation about the 2 scores?
                                                                                                   
                                                                                                   "We recommend inspecting both 'Threshold Score' and 'Cluster Score' (more relevant in larger gene sets, n>50).",
                                                                                                   # "The higher the score of the query set\\, the more co-evolved the query genes are predicted to be\\. ",
                                                                                                   "In general, the higher the black diamond (representing the query gene set), the more co-evolved the genes in the query.",
                                                                                                   "In each clade, the analysis is using only the query genes that are conserved in at least 10% of the clade's species.",
                                                                                                   "Pick a clade in the 'Per-Clade Output' part above to see which genes are conserved within that clade.",
                                                                                                   "Clades with less than 3 conserved query genes are ommited.",
                                                                                                   "Please note that this analysis is intended to give only a general impression of how well your genes co-evolve."
                                                                                       ))
                                                                                ) # column
                                                                              ), #fluidRow
                                                                              fluidRow(
                                                                                column(8, offset = 1,
                                                                                       withSpinner(plotOutput("default_rnd_sig")),
                                                                                       br(),
                                                                                       actionButton("pop_rnd_sig_download","Modify and Download Plot"),
                                                                                       br(),
                                                                                       br(),
                                                                                       actionButton("show_statistics_btn","Show Statistics"),
                                                                                       hidden(div(id="statistics_section",
                                                                                                  br(),
                                                                                                  h4("Statistical Significance Results", style="font-weight:bold;"),
                                                                                                  withSpinner(DT::dataTableOutput("rnd_sig_stats_table")),
                                                                                                  br(),
                                                                                                  downloadButton("download_rnd_stats","Download Statistics Table")
                                                                                       ))
                                                                                       #plotOutput("test2"),
                                                                                       #plotOutput("test3")
                                                                                ),
                                                                                column(1, style = "border: 1px solid; padding-top:5px; padding-bottom:5px;",
                                                                                       h4("Parameters Tuning", 
                                                                                          style="font-size:17px; text-align:center; font-weight:bold; padding-bottom:5px"),
                                                                                       radioButtons("rnd_sig_type","Pick metric:",
                                                                                                    c(
                                                                                                      "Threshold Score" ="threshold" ,
                                                                                                      #"0.65" = "065min",
                                                                                                      #"0.7" ="07min",
                                                                                                      #"0.75"="075min",
                                                                                                      
                                                                                                      "Cluster Score"="Cluster_S"
                                                                                                    )),
                                                                                       br(),
                                                                                       conditionalPanel(condition = "input.rnd_sig_type=='threshold'",
                                                                                                        sliderInput("rnd_sig_thresh","Pick threshold",min=0.65,max=0.9,step = 0.05,value = 0.7)),
                                                                                       br(),
                                                                                       radioButtons("rnd_plot_type","Pick type:",
                                                                                                    choices = c(
                                                                                                      "Scatter plot" ="scatter",
                                                                                                      #"0.65" = "065min",
                                                                                                      #"0.7" ="07min",
                                                                                                      #"0.75"="075min",
                                                                                                      
                                                                                                      "Violin plot"="violin",
                                                                                                      "Combined"="combined"
                                                                                                    ),
                                                                                                    selected = "combined")
                                                                                )
                                                                              ) # fluidRow
                                                             ),#input.checkbox_rnd_sig conditional panel
                                                             
                                                             # hr()#,
                                                             #p("This web application was developed by Tomer Tsaban of the Tabach lab.")
                                                             
                                            )## close conditional panel on qq input validity
                           ),##close condition="input.anlz_type=='qq'"
                           ##################################################################################################################
                           
                           conditionalPanel(condition="input.anlz_type=='qn'",
                                            br(),
                                            fluidRow(
                                              column(4, offset = 4,
                                                     # change back to h3 if multiple genes analysis is enabled
                                                     h2("Insert gene of interest: ",style="text-align:center;"),
                                                     # h2("Insert gene of interest: ",style="text-align:center;"),
                                                     h5("Use valid HGNC symbols without quotemarks",style="color:black;text-align:center;"),
                                                     textInput("user_genes_qn","",placeholder = "e.g. UBA5", width = "400px"),
                                                     hidden(actionButton("pop_paralog_attention_modal_qn","Modal attention"))
                                              )
                                            ),
                                            #br(),
                                            conditionalPanel(condition="input.user_genes_qn!=''",
                                                             h4(textOutput("valid_input_qn_red"),style="color:red;text-align:center;"),
                                                             h4(textOutput("valid_input_qn_green"),style="color:green;text-align:center;")
                                            ),
                                            #br(),
                                            
                                            
                                            conditionalPanel(condition="output.valid_input_qn_green=='Your query is valid.' || output.valid_input_qn_green=='You updated your query. please press Submit again'",
                                                             
                                                             h5("After submission, computation may take a few seconds to begin",style="color:green;text-align:center;"),
                                                             actionButton("btn_submit_qn","Submit")
                                                             #br(),
                                            ),
                                            #conditionalPanel(condition = "length(input$user_genes)==1",
                                            conditionalPanel(condition = "(input.btn_submit_qn>0 && output.valid_input_qn_green=='Your query is valid.')",
                                                             hr(style="border:solid 3px;"),
                                                             
                                                             fluidRow(
                                                               column(10, offset = 1,
                                                                      uiOutput(outputId = "all_clades_output_title_qn"),
                                                                      br(),
                                                                      tags$div(h4(style = "text-align:left;  line-height: 1.5; margin: 0 auto; padding-bottom: 2%;",
                                                                                  "This table presents the top 100 co-evolved genes with the query gene in each of 17 clades.",
                                                                                  "A gene's per clade score indicates how co-evolved the gene is with the query from 1 to 100 (lower is better).",
                                                                                  "The CladeOScope score indicates how co-evolved the gene is across all the clades.",
                                                                                  "Lower CladeOScope score = stronger co-evolution."
                                                                      )),
                                                                      tags$div(class="def_anlz_h4",h4("Results Table",style="font-weight:bold;",
                                                                                                      popify(icon("info-circle"),title = "Co-evolved Genes in All Clades Table",content = paste0("This table allows you to check which genes are most ", 
                                                                                                                                                                                                 "co\\-evolved to your query in each clade\\. ",
                                                                                                                                                                                                 "CladeOScope computes the 100 most co-evolved genes in each clade\\. ",
                                                                                                                                                                                                 "A gene\\'s \\'score\\' indicates how co\\-evolved the gene is to the query from 1 to 100 \\(lower is better\\)\\. ",
                                                                                                                                                                                                 "The integrated score indicates how co\\-evolved the gene across all the clades\\. ",
                                                                                                                                                                                                 "Higher integrated score \\= stronger co\\-evolution\\. "),
                                                                                                             trigger="click",placement = "right"),
                                                                                                      popify(icon("bug"),title = "Clade legend",content = paste0("Eukrayota = all 1905 available eukrayotic species; Chordata = chordates, possessing notochord; ",
                                                                                                                                                                 "Mammalia = mammals; Archelosauria = reptiles and birds; ",
                                                                                                                                                                 "Platyhelminthes = flat worms; Ecdysozoa = mostly arthropods and nemtodes; ",
                                                                                                                                                                 "Nematoda = nematodes; Arthropoda = Arthropods; ",
                                                                                                                                                                 "Ascomycota = sac-fungi; Basidiomycota = filamentous fungi; Fungi Incertae Sedis = other types of fungi not previously tagged; ",
                                                                                                                                                                 "Viridiplantae = green plants; Eudicotyledons = eudicots; Liliopsida = monocots, e.g. grains; ",
                                                                                                                                                                 "Stramenopiles = mostly algae; Alveolata = protists;"),
                                                                                                             
                                                                                                             placement = "right",trigger = "click",options = list(container="body"))
                                                                                                      
                                                                      )
                                                                      
                                                                      ),
                                                                      withSpinner(DT::dataTableOutput("clade_rank_table_qn")),
                                                                      br(),
                                                                      br(),
                                                                      hr()
                                                               )
                                                             ),
                                                             
                                                             fluidRow(style="height:100px;",
                                                                      column(2, offset=1,
                                                                             br(),
                                                                             #actionButton("zoom_clade_rank","Zoom plot"),
                                                                             #actionButton("pop_clade_rank","Modify and Download Plot"),
                                                                             downloadButton("download_clade_rank_tab_qn","Download Table")
                                                                             #downloadButton("download_species_scores_qn","Download species scores")
                                                                      )
                                                             ),
                                                             hr(id="per_clade_output", style="border:solid 3px;"),
                                                             # tags$div(id="per_clade_output", hr(style="border:solid 3px;")),
                                                             # br(),
                                                             fluidRow(
                                                               column(10, offset = 1,
                                                                      uiOutput(outputId = "per_clade_output_title_qn"),
                                                                      br(),
                                                                      tags$div(h4(style = "text-align:left;  line-height: 1.5; margin: 0 auto; padding-bottom: 2%;",
                                                                                  "These graphs show the top co-evolving genes both as phylogenetic profiles and in a correlation heatmap.",
                                                                                  "You can select the clade and the number of genes.",
                                                                                  "For simplicity, the Length Normalized Phylogenetic Profiles heatmap represents phylogenetic profiles. Each column represents a species, and each row a gene.",
                                                                                  "The species are arranged from the closest to humans on the left, to the more distant species on the right.",
                                                                                  "Darker blue = more conserved gene. The correlation heatmap represents the Pearson correlation scores of the normalized phylogenetic profiles of the presented genes. Darker red = higher correlation."
                                                                      )))
                                                             ),
                                                             fluidRow(
                                                               column(10, offset = 1,
                                                                      radioButtons("n_most_qn","How many output genes to inspect?",inline=T,
                                                                                   c("10"="10",
                                                                                     "25"="25",
                                                                                     "50"="50",
                                                                                     "75"="75",
                                                                                     "100"="100"),
                                                                                   selected = "25"))
                                                             ),
                                                             fluidRow(
                                                               column(10, offset = 1,
                                                                      br(),
                                                                      # Changed by Idit 1/2023 to display only clades with co-evolved genes
                                                                      radioButtons("default_clade_qn",inline=T, "Pick a clade",
                                                                                   c(relevant_clades)))
                                                             ),
                                                             br(),
                                                             fluidRow(column(6,offset = 3,
                                                                             h4(textOutput("query_length_qn"),style="text-align:center;"),
                                                                             verbatimTextOutput("most_cor_vector_qn_text"),
                                                                             h4(textOutput("after_paralog_filtration_head_qn"),style="text-align:center;"),
                                                                             #h4("After paralog filtration",style="text-align:center;"),
                                                                             verbatimTextOutput("most_cor_filt_qn"),
                                                                             actionButton("pop_result_tab_qn","Gene List Including Paralogs"),
                                                                             downloadButton("download_filt_qn","Download Filtered List"),
                                                                             downloadButton("download_full_qn","Download Unfiltered List"),
                                                                             hr()#,
                                                                             
                                                                             
                                                             )),
                                                             fluidRow(style="padding-left:50px; padding-right:50px;",
                                                                      # Large heatmap of qn
                                                                      column(9,
                                                                             fluidRow(
                                                                               column(12,
                                                                                      h4("Length Normalized Phylogenetic Profiles: Gene by Species",
                                                                                         style="font-size:17px; text-align:center; font-weight:bold;",
                                                                                         popify(icon("info-circle"),title = "Length Normalized Phylogenetic Profiles: Gene by Species",content = paste0("This heatmap shows the phylogenetic profiles of the output genes\\. ",
                                                                                                                                                                                                        "The genes are clustered by their correlation pattern\\, which is presented in the dendrogram on the leftmost side of the heatmap\\. ",
                                                                                                                                                                                                        "Each row corresponds to a gene\\, and each column to a species\\. ",
                                                                                                                                                                                                        "Each pixel depicts \\'Evolutionary Conservation\\' score of gene Y in species X\\. ",
                                                                                                                                                                                                        "Colors illustrate the conservation values\\, darker \\(blue\\) means higher value\\. ",
                                                                                                                                                                                                        "Hovering the mouse over a pixel\\, will present the cell\\'s value\\, Y axis gene \\(row\\) and X axis species \\(column\\)\\. ", 
                                                                                                                                                                                                        "Additional manipulation options are available via the toolbar at the top of the heatmap\\. "),
                                                                                                placement = "left",trigger = "click",options = list(container="body")),
                                                                                         popify(icon("file"),title = "Query Phylogenetic Profile",content = paste0("For your gene of query\\, it is also possible to download the phylogenetic profiles of the top co-evolved genes\\. ",
                                                                                                                                                                   "A csv file including the gene\\'s conservation score in each species ",
                                                                                                                                                                   "displayed in the \\'LNPP Gene by Species\\' heatmap will be downloaded\\. ",
                                                                                                                                                                   "To download it\\, press the \\'Modify and Download Plot\\' button\\, and then the \\'Download Phylogenetic Profile\\' button\\. "),
                                                                                                
                                                                                                placement = "left",trigger = "click",options = list(container="body"))
                                                                                         
                                                                                         
                                                                                      ), # h4
                                                                                      br(),
                                                                                      div(img(src="single_gene_ht_legends_horiz.svg"), style = "text-align: center;"),
                                                                                      withSpinner(iheatmaprOutput("default_bar_map_qn", height = "100%", width = "100%")),
                                                                                      #height = "750px")), - changed as it caused the download button to disappear in 75/100 genes
                                                                                      actionButton("pop_barmap_qn","Modify and Download Plot")
                                                                               ) # column 12
                                                                             ) # fluidRow
                                                                             # fluidRow(
                                                                             #   column(10,
                                                                             #          
                                                                             #          withSpinner(iheatmaprOutput("default_bar_map_qn", height = "100%", width = "100%")),
                                                                             #          #height = "750px")), - changed as it caused the download button to disappear in 75/100 genes
                                                                             #          actionButton("pop_barmap_qn","Modify and Download Plot")
                                                                             #          #downloadButton("download_species_scores_qn","Download species scores",style="position:relative")
                                                                             #   ),
                                                                             #   column(2,
                                                                             #          div(img(src = "single_gene_ht_legends.svg"), style = "margin-top: 50px;")
                                                                             #          # div(style="float:right", img(src = "clades_annotation.png", align = "right"))
                                                                             #   )
                                                                             # ) # fluidRow
                                                                      ), # column 9
                                                                      
                                                                      # Small heatmap of qn
                                                                      column(3, style="position:relative; z-index:10;",
                                                                             h4("Correlation of Normalized Phylogenetic Profiles",
                                                                                style="font-size:17px; text-align:center; font-weight:bold;",
                                                                                popify(icon("info-circle"),title = "Correlation of Normalized Phylogenetic Profiles",trigger = "click",
                                                                                       content = paste0("This heatmap shows the correlations between ",
                                                                                                        "the phylogenetic profiles of the output genes\\. ",
                                                                                                        "The genes are clustered by their correlation pattern\\, ", 
                                                                                                        "which is presented in the dendrogram ",
                                                                                                        "both in the upper and leftmost sides of the heatmap\\. ",
                                                                                                        #"\n",      
                                                                                                        "Hovering the mouse over a pixel\\, ",
                                                                                                        "will present the cell\\'s value\\, ", 
                                                                                                        "X axis gene \\(column\\) and Y axis gene \\(row\\) comparison\\. ",
                                                                                                        "Additional manipulation options are available via the toolbar at the top of the heatmap. "
                                                                                       ),
                                                                                       placement = "left",options = list(container = "body"))
                                                                             ),
                                                                             br(),
                                                                             div(img(src="corr_legend_horiz.svg"), style = "text-align: center;"),
                                                                             br(),
                                                                             div(id="heatmaps", withSpinner(iheatmaprOutput("default_cor_map_qn", height = "100%")))
                                                                             # br()
                                                                      ) # column 3
                                                             ) , # fluidRow
                                                             br()
                                            )## close conditional panel
                           ) # close conditional "input.anlz_type=='qn'"
                           
                           ##################################################################################################################
           ) # column
           ), # fluidRow
           hr(),
           h6(HTML("All rights reserved to the ","<a href='https://www.tabach-lab.com' target='_blank'>Tabach lab.</a>"),style="text-align:center;"),
           h6("Developed by Tomer Tsaban, Dana Sherill-Rofe and Idit Bloch of the Tabach lab. Maintained by Idit Bloch",style="text-align:center;")
  ) # analyze_tab_panel

about_tab_panel <-
  tabPanel("About",
           fluidRow(column(10,offset = 1,
                           div(style = "font-size: 16px;",
                               HTML(
                                 '<p><u><span style="line-height: 107%;">About:</span></u></p>
                                                            <p>CladeOScope was developed by the Tabach group for co-evolution analysis of human genes.</p>
                                                            <p style="margin-bottom: 5px;">We focus on comparative genomics. Our research spans three related themes:</p>
                                                            <ol>
                                                            <li>developing state of the art algorithms for the identification of novel factors in known pathways or diseases.</li>
                                                            <li>Co-evolution methods for drug repositioning.</li>
                                                            <li>Biological validation.</li>
                                                            </ol>
                                                            <p>CladeOScope is the result of our efforts to make phylogenetic profiling analysis simpler, more precise, in larger scales, and available to all researchers.</p>
                                                            <p style="margin-bottom: 5px;">Update on June 2022:<br>
                                                            <ol style="list-style-type: none; padding-left: 20px">
                                                            <li>The set of species was expanded from 1028 to 1905 eukaryotic species.</li>
                                                            <li>Phylogenetic profiles were updated based on integrated information from three different databases:</li>
                                                            <li>Ensembl (release 100), NCB Genomes Refseq (August 2020) and Uniprot reference proteomes (Release 2020_04).</li>
                                                            </ol>
                                                            <p>
                                                            <p style="margin-bottom: 5px;">Update on July 2024:<br>
                                                            <ol style="list-style-type: none; padding-left: 20px">
                                                            <li>Multiple gene analysis was added to the query options. The user can insert a set of 3-100 genes, and explore the co-evolution of the query through the phylogenetic profile heatmap, the correlation heatmap, and a comparison of the co-evolution significance to thousands of random genes sets and to the Krebs cycle pathway.</li>
                                                            </ol>
                                                            <p/><br/>
                                                            <strong><p><span style="line-height: 107%;">Cite CladeOScope:</span></p>
                                                            <p>Tsaban Tomer, Doron Stupp, Dana Sherill-Rofe, Idit Bloch, Elad Sharon, Ora Schueler-Furman, Reuven Wiener, and Yuval Tabach. <a href="https://doi.org/10.1093/nargab/lqab024" target="_blank">"CladeOScope: functional interactions through the prism of clade-wise co-evolution."</a> NAR Genomics and Bioinformatics 3, no. 2 (2021): lqab024.
                                                            </p></strong>
                                                            <p/><br/>
                                                            <p><u><span style="line-height: 107%;">Additional Reference: </span></u></p>
                                                            <ol>
                                                            <li>Tabach, Y., et al., Identification of small RNA pathway genes using patterns of phylogenetic conservation and divergence. Nature, 2013. 493(7434): p. 694-698.</li>
                                                            <li style="margin-bottom: .0001pt;">Tabach Y., et la. Human disease locus discovery and mapping to molecular pathways through phylogenetic profiling. Mol Syst Biol, 2013,9: p. 692.</li>
                                                            <li style="margin-bottom: .0001pt;">Sherill-Rofe, D., et al., Novel players in the homologues recombination repair pathway revealed through local and global co-evolution analysis across hundreds of genomes Accepted, 2018.</li>
                                                            </ol>
                                                            <p><u><span style="line-height: 107%;">Contact:</span></u></p>
                                                            <p>Cladeoscope@gmail.com</p>'
                               ) # HTML
                           ) # div
           )),
           hr(),
           h6(HTML("All rights reserved to the ","<a href='https://www.tabach-lab.com' target='_blank'>Tabach lab.</a>"),style="text-align:center;"),
           h6("Developed by Tomer Tsaban, Dana Sherill-Rofe and Idit Bloch of the Tabach lab. Maintained by Idit Bloch",style="text-align:center;")
  ) # about_tab_panel

#----

ui2 <- tagList(
  
  fluidPage(
    useShinyjs(), 
    
    # Added 06/2022 for GA Cookies
    HTML('<script src="js.cookie.min.js"></script>'),
    tags$head(includeHTML("www/google-analytics.html"),
              tags$link(rel="shortcut icon", href="favicon.ico")),
    tags$script(HTML('
                  $(document).on("shiny:connected", function(){
                    var cookies_accept = Cookies.get("cookies_accepted");
                    if(cookies_accept === "true") {
                      $("#cookie-disclaimer").css("display", "none");
                      return;
                    }
                    $("#cookie-disclaimer").css("display", "block");
                    $("#cookie-accept-btn").click(function() {
                      Cookies.set("cookies_accepted", true, { expires: 365, sameSite: "Lax" }); 
                      $("#cookie-disclaimer").css("display", "none");
                      gtag("consent", "update", {
                            "analytics_storage": "granted"
                          });
                      });
                  });

                  function removeHash() {
                    if(window.location.hash) {
                      history.replaceState("", document.title, 
                                            window.location.origin + window.location.pathname + window.location.search);
                    }
                  }                  
                  
                  Shiny.addCustomMessageHandler("remove_hash_on_input_click", function(input_id) {
                    var inputBox = document.getElementById(input_id);
                    if (inputBox) {
                      inputBox.addEventListener("click", function() {
                        removeHash();
                      });
                    }
                  });
                  
                  $(document).on("shiny:value", function(event) {
                    if(event.name == "default_cor_map_qn") {
                      if(window.location.hash) {
                        var hash = window.location.hash.slice(1);
                        var anchor_element = document.getElementById(hash);
                        if(anchor_element != null) {
                          anchor_element.scrollIntoView();
                        }
                      }
                    }
                  });
                 ')),
    # Until here for GA Cookies and external URL with "gene="
    tags$head(tags$title("CladeOScope - Tabach Lab")),
    # tags$head(HTML("<title>CladeOScope - Tabach Lab</title>")),
    # useShinyalert(),
    ########################################## Embedded CSS file ###################        
    # tags$head(
    #   includeCSS("www/stylesheet.css")
    # ), 
    tags$head(
      tags$link(rel = "stylesheet", type = "text/css", href = "stylesheet.css")
    ),
    bsModal("resolution",trigger = "pop_cormap_qq",size = "small",
            h3("Download Plot"),
            radioButtons("png_or_pdf","Choose output format:",inline=T,
                         c("PNG"="PNG",
                           "PDF"="PDF")
            ),
            h4("Modify the plot (optional):"),
            # h5("Plot Title: "),
            div(class = "inline", textInput("plot_title",label = "Plot Title:")),
            br(),
            div(class = "inline", checkboxGroupInput("change_font_size","Modify font size? ",
                                                     c("Yes"))),
            br(),
            conditionalPanel(condition="input.change_font_size=='Yes'",
                             sliderInput("row_font_size",label = "Y axis font size",min = 1,max = 100,value = 13),
                             sliderInput("col_font_size",label = "X axis font size",min = 1,max = 100,value = 13)
            ),
            conditionalPanel("input.png_or_pdf=='PNG'",
                             h5(textOutput("png_optimal_size_text")),
                             div(class = "inline", textInput("png_plot_width","Width:",value = 2000),
                                 textInput("png_plot_height","Height:",value = 1000)),
                             br(),
                             hidden(downloadButton("download_cormap_qq_png","Download PNG"),# "Download Correlation Heatmap"),
                                    downloadButton("download_barmap_qq_png","Download PNG"),# "Download Barcode Heatmap"),
                                    downloadButton("download_cormap_qn_png","Download PNG"),# "Download Correlation Heatmap"),
                                    downloadButton("download_barmap_qn_png","Download PNG"),# "Download Barcode Heatmap")
                                    downloadButton("download_clade_rank_plot_qn_png","Download PNG"), # Download clade rank plot in QN
                                    downloadButton("download_rnd_sig_png","Download PNG") # Download rnd sig in QQ
                             )),
            conditionalPanel("input.png_or_pdf=='PDF'",
                             h5(textOutput("pdf_optimal_size_text")),
                             div(class = "inline", textInput("pdf_plot_width","Width:",value = 20),
                                 textInput("pdf_plot_height","Height:",value = 10)),
                             br(),
                             hidden(
                               downloadButton("download_rnd_sig_pdf","Download PDF"),
                               downloadButton("download_clade_rank_plot_qn_pdf","Download PDF"),
                               downloadButton("download_barmap_qn_pdf","Download PDF"),
                               downloadButton("download_cormap_qn_pdf","Download PDF"),
                               downloadButton("download_barmap_qq_pdf","Download PDF"),
                               downloadButton("download_cormap_qq_pdf","Download PDF")
                             )),
            hidden(div(id="download_profiles_div",
                       hr(),
                       h3("Download Phylogenetic Profiles"),
                       radioButtons("lpp_or_npp","Choose output:",inline=T,
                                    choiceNames=list(HTML("NPP<br/>As used for analysis"), HTML("LPP<br/>As in heatmap")),
                                    choiceValues = list("NPP", "LPP")
                       ),
                       br(),
                       # hidden(downloadButton("download_species_scores_qn","Download Phylogenetic Profile")),
                       # replaced by one same button for both qq & qn:
                       hidden(downloadButton("download_species_scores","Download CSV"))
            ))
    ),
    
    # bsModal("full_paralog_tab",trigger = "pop_result_tab_qq",size = "large",
    #         h3("Gene List Including Paralogs: "),
    #         tags$a(href="https://www.genecards.org/","By 'GeneCards'",target="_blank"),
    #         hidden(DT::dataTableOutput("deb_tab_filt_user_query_qn"),
    #                # DT::dataTableOutput("deb_tab_filt_user_query_qq"),
    #                br(),
    #                hidden(downloadButton("download_result_tab_qq","Download"),# "Download Correlation Heatmap"),
    #                       downloadButton("download_result_tab_qn","Download")# "Download Barcode Heatmap"),
    #                       
    #                )
    #         )
    #         
    # ),
    
    bsModal("paralog_attention_qq",trigger = "pop_paralog_attention_modal_qq",size = "large",
            h3("Your query includes paralogs!"),
            p("
                          It's possible to also submit a paralog-filtered gene set.
                          Such a set is provided in the output of every analysis.")
            
    ),
    
    bsModal("paralog_attention_qn",trigger = "pop_paralog_attention_modal_qn",size = "large",
            h3("Results Include Paralogs!"),
            # change back to commented HTML when multiple genes analysis is enabled 
            HTML("<p>
                             A paralog-filtered gene set is provided in the output of every analysis.<br>
                             For convenience, this popup will only appear for the <strong>first query</strong>.
                             </br></p>"
                 
            )
            # HTML("<p>
            #                  It's possible to also submit a paralog-filtered gene set.
            #                  Such a set is provided in the output of every analysis.<br>
            #                  for convenience, this popup will only appear for the <strong>first 'Single gene' analysis performed</strong>.
            #                  </br></p>"
            #      
            # )
    ),
    
    ############################# UI objects #######################################
    #fluidRow(style="background:url(https://preview.ibb.co/ewigFq/tree.png) no-repeat center center;background-size:cover;",
    # fluidRow(style="background:url(https://preview.ibb.co/cEnFBV/better-Ratio-test.png) no-repeat center center;background-size:cover;",
    fluidRow(style="background:url(better-Ratio-test.png) no-repeat center center;background-size:cover;",
             tags$div(class="banner_headline",h2("CladeOScope"))
             #tags$img(src="https://image.ibb.co/mqkKi0/milky-way-starry-sky-night-sky-star-956981.jpg")
    ),
    
    ################################################################################
    
    navbarPage("",id="base_nav",
               #title=div(img(src="http://www.huji.ac.il/logo/HUJI_LogoEng_hor.jpg"), "My Title in the Navbar"),
               # Added 06/2022 for GA Cookies consent
               footer = div(id="cookie-disclaimer", style="display: none;",
                            div(id="cookie-inner",
                                div(id="cookie-msg",
                                    p("We use cookies and similar technologies to enable services and functionality on our site and to understand your interaction with our service.", 
                                      br(), "By clicking here, you agree to our use of such technologies for marketing and analytics. See ",
                                      a(href="https://support.google.com/analytics/answer/6004245", target="_blank", "Privacy Policy"))
                                ),
                                div(id="cookie-accept-div", a(id="cookie-accept-btn", href="javascript:void(0)", "Got it!")
                                )
                            ))
               
    )#navbar
  )##fluidpage
  
  #navbarPage("test")
)#}

ui = (htmlOutput("page"))

################################################################################
## helper function for iheatmapr widgets 
renderIheatmap2 <- function(expr, env = parent.frame(), quoted = FALSE) {
  if (!quoted) { expr <- substitute(expr) } # force quoted
  htmlwidgets::shinyRenderWidget(expr, iheatmaprOutput, env, quoted = TRUE)
}

################################################################################

server = (function(input, output,session) {
  
  ## Added 072022 for direct URL request from GeneCards
  observe({
    query <- parseQueryString(session$clientData$url_search)
    # print("query:")
    # print(query)
    # print(query[['gene']])
    if (is.null(query[['gene']])) {
      if(is.null(input$skip_to_analyze)) {
        appendTab(inputId = "base_nav", tab = home_tab_panel, select = T)
        appendTab(inputId = "base_nav", tab = help_tab_panel)
        appendTab(inputId = "base_nav", tab = analyze_tab_panel)
        appendTab(inputId = "base_nav", tab = about_tab_panel)
      }
    }
    else {
      if(is.null(input$skip_to_analyze)) {
        
        appendTab(inputId = "base_nav", tab = home_tab_panel)
        appendTab(inputId = "base_nav", tab = help_tab_panel)
        appendTab(inputId = "base_nav", tab = analyze_tab_panel, select = T)
        appendTab(inputId = "base_nav", tab = about_tab_panel)
      } else {
        updateNavbarPage(session, inputId = "base_nav", selected = "Analyze")
      }
      
      updateTextInput(inputId = "user_genes_qn", value = query[['gene']])
      
      # print("input$user_genes_qn:")
      # print(input$user_genes_qn)
      
      hash <- getUrlHash()
      updated_query <- paste0("?", hash)
      if(!is.null(query[['clade']])) {
        clade <- query[['clade']]
        if(clade %in% relevant_clades) {
          updateRadioButtons(session, "default_clade_qn", selected = clade)
          # leave the "clade=XX" in the query URL, so that it will not be set to "Eukaryota" by the observer
          updated_query <- paste0("?clade=", clade, hash)
        }
      }
      
      # Added this to ensure the click is run when the input field and the default clade are already updated (used to raise error before the "req" was added)      
      req(input$user_genes_qn)
      req(input$default_clade_qn)
      click("btn_submit_qn")
      
      # This is for the next "click", with another gene as input, we don't want the hash to stay forever..
      session$sendCustomMessage("remove_hash_on_input_click", "btn_submit_qn")
      
      # Added this to remove the "gene=" querystring - otherwise it prevents any other gene typing in the input field..
      updateQueryString(updated_query, mode = "push")
    }
  })
  
  ################## validity text red \ green color #####################
  valid_color_qq<-reactive({
    if(input$anlz_type=="qq"){
      comma_vec<-gsub(';|,|_|"|”|“|%|$|#|*|@'," ", input$user_genes_qq)
      validation_gene_vector<-unlist(strsplit(comma_vec,split=" ",fixed=F))
      validation_gene_vector<-toupper(validation_gene_vector)
      validation_gene_vector<-validation_gene_vector[validation_gene_vector>0]
      validation_gene_vector<-unique(validation_gene_vector)
      valid_check<-validation_gene_vector %in% rownames(NPP_mat)
      user_genes_length<-length(validation_gene_vector)
      
      # updateTextInput(session, inputId = "user_genes_qq", 
      #                 value = paste0(validation_gene_vector, collapse = ", "))
      # 
      if((user_genes_length<3 & (length(which(valid_check=="FALSE"))==0)) || ((user_genes_length>100 & (length(which(valid_check=="FALSE"))==0)))){
        return(list(1))
      }else if(user_genes_length<2 & (length(which(valid_check=="FALSE")))>0){
        two_out<-paste0("INVALID QUERY! some genes are not recognized: ",validation_gene_vector[!valid_check])
        return(list((2),two_out))
      }else if((length(which(valid_check=="FALSE")))>0){
        invalid_genes<-paste0(validation_gene_vector[!valid_check],collapse = " ")
        three_out<-paste0("INVALID QUERY! some genes are not recognized: ",invalid_genes)
        return(list((3),three_out))
      }else if(input$btn_submit_qq>0 && (compare_user_text_qq()!=input$user_genes_qq)){
        return(list(4))
        
      }else {return(list(5))}
      ## HERE ADD CHECKING WITH NPP AND MAYBE ALSO GENE CARDS ##
      
    }  
    
  })
  
  valid_color_qn<-reactive({
    if(input$anlz_type=="qn"){
      comma_vec<-gsub(';|,|_|"|%|$|#|*|@|\''," ", input$user_genes_qn)
      comma_vec<-unlist(comma_vec)
      validation_gene_vector<-unlist(strsplit(comma_vec,split=" ",fixed=F))
      validation_gene_vector<-toupper(validation_gene_vector)
      validation_gene_vector<-validation_gene_vector[validation_gene_vector>0]
      validation_gene_vector<-unique(validation_gene_vector)
      valid_check<-validation_gene_vector %in% rownames(NPP_mat)
      user_genes_length<-length(validation_gene_vector)
      
      updateTextInput(session, inputId = "user_genes_qn", value = validation_gene_vector)
      
      if(user_genes_length>1){
        return(list(1))
      }else if((length(which(valid_check=="FALSE")))>0){
        invalid_genes<-paste0(validation_gene_vector[!valid_check],collapse = " ")
        three_out<-paste0("INVALID QUERY! gene is not recognized: ",invalid_genes)
        return(list((2),three_out))
      }else if(input$btn_submit_qn>0 && (compare_user_text_qn()!=input$user_genes_qn)){
        return(list(3))
        #}else if(input$btn_submit_qn>0 && (compare_user_N_qn()!=input$n_most_qn)){
        #        return(list(3))
      }else {
        return(list(4))
      }
      ## HERE ADD CHECKING WITH NPP AND MAYBE ALSO GENE CARDS ##
      
    }   
    
  })
  
  observeEvent(input$user_genes_qq,{
    input$btn_submit_qq
    if(input$user_genes_qq!=""){
      if(valid_color_qq()[[1]]==1 || valid_color_qq()[[1]]==2 || valid_color_qq()[[1]]==3){
        shinyjs::show("valid_input_qq_red")
        hide("valid_input_qq_green")
        # print("0_qq")
        
      }else if(valid_color_qq()[[1]]==5 || valid_color_qq()[[1]]==4) {
        shinyjs::show("valid_input_qq_green")
        hide("valid_input_qq_red")
        # print("1_qq")
      }
      
    } # else {print("not yet")}
  })
  
  observeEvent(input$user_genes_qn,{
    input$btn_submit_qn
    if(input$user_genes_qn!=""){
      if(valid_color_qn()[[1]]==1 || valid_color_qn()[[1]]==2){
        shinyjs::show("valid_input_qn_red")
        hide("valid_input_qn_green")
        # print("0_qn")
        
      }else if(valid_color_qn()[[1]]==3 ||valid_color_qn()[[1]]==4) {
        shinyjs::show("valid_input_qn_green")
        hide("valid_input_qn_red")
        # print("1_qn")
      }
      
    }
  })
  
  output$all_clades_output_title_qn <- renderUI({
    h2(paste0("Co-evolved Genes in All Clades for Gene ", input$user_genes_qn),
       style="text-align:center;")
  })
  
  output$per_clade_output_title_qn <-  renderUI({
    tags$div(class="def_anlz_h3",
             h2(paste0("Per-Clade Output for Gene ", input$user_genes_qn)))
  })
  
  output$valid_input_qq_red<-renderText({
    
    if(valid_color_qq()[[1]]==1){
      print("INVALID QUERY! please enter a set of genes (size between 3 and 100), or switch to 'Single Gene Analysis'")
    }else if(valid_color_qq()[[1]]==2){
      print(valid_color_qq()[[2]])
      #print(paste0("INVALID QUERY! some genes are not recognized: ",validation_gene_vector[!valid_check]))
    }else if(valid_color_qq()[[1]]==3){#((length(which(valid_check=="FALSE")))>0){
      print(valid_color_qq()[[2]])
      # invalid_genes<-paste0(validation_gene_vector[!valid_check],collapse = " ")
      # print(paste0("INVALID QUERY! some genes are not recognized: ",invalid_genes))
      #print(gene_vector[!valid_check])
    }#else if(input$btn_submit_qq>0 && (compare_user_text_qq()!=input$user_genes_qq)){
    #print("You updated your query. please press Submit again")
    #}else if ((user_genes_length())){
    
    #}#else {print("Your query is valid.")}
    ## HERE ADD CHECKING WITH NPP AND MAYBE ALSO GENE CARDS ##
    
  })
  
  output$valid_input_qq_green<-renderText({
    
    if(valid_color_qq()==4){
      print("You updated your query. please press Submit again")
      #}else if ((user_genes_length())){
      
    }else if(valid_color_qq()==5){
      
      print("Your query is valid.")
    }
    ## HERE ADD CHECKING WITH NPP AND MAYBE ALSO GENE CARDS ##
    
  })
  
  output$valid_input_qn_red<-renderText({
    
    if(valid_color_qn()[[1]]==1){#(user_genes_length())>1){
      print("INVALID QUERY! You entered more than 1 gene. please pick a single gene, or switch to 'Multiple Gene Analysis'")
    }else if(valid_color_qn()[[1]]==2){#(length(which(valid_check=="FALSE")))>0){
      #invalid_gene<-paste0(validation_gene_vector[!valid_check],collapse = " ")
      print(valid_color_qn()[[2]])
    }#else if(input$btn_submit_qn>0 && (compare_user_text_qn()!=input$user_genes_qn)){
    #print("You updated your query. please press Submit again")
    
    #}
    ## HERE ADD CHECKING WITH NPP AND MAYBE ALSO GENE CARDS ##
    
  })
  
  output$valid_input_qn_green<-renderText({
    #if(input$btn_submit_qn>0 && compare_user_N_qn()!=input$n_most_qn){
    #        print("You updated your query. please press Submit again")
    #}else 
    if(valid_color_qn()[[1]]==3){#input$btn_submit_qn>0 && (compare_user_text_qn()!=input$user_genes_qn)){
      print("You updated your query. please press Submit again")
    }else if(valid_color_qn()[[1]]==4){
      print("Your query is valid.")
    }
    ## HERE ADD CHECKING WITH NPP AND MAYBE ALSO GENE CARDS ##
    
  })
  
  ##################################################
  ## reactive helper function for usecases of single gene vs gene groups
  
  # output$query_length_qq<-renderText({
  #   input$btn_submit_qq
  #   if(input$anlz_type=="qq"){
  #     qq_filt_text<-paste0("Query After Paralog Filtration (",length(user_query()[[2]])," Genes): ")
  #     #print("Query after paralog filtration: ")
  #   }#else if(input$anlz_type=="qn"){
  #   #       print("Most correlative genes after paralog filtration: ")
  #   #}
  #   
  # })
  
  output$query_length_qn<-renderText({
    input$default_clade_qn
    input$n_most_qn
    #if(input$anlz_type=="qq"){
    #        print("Query after paralog filtration: ")
    if(input$anlz_type=="qn"){
      if(input$n_most_qn=="50") {
        updateTextInput(session, inputId = "png_plot_height", value = 1500)
        updateTextInput(session, inputId = "pdf_plot_height", value = 15)
      } else if(input$n_most_qn=="75") {
        updateTextInput(session, inputId = "png_plot_height", value = 2000)
        updateTextInput(session, inputId = "pdf_plot_height", value = 20)
      } else if(input$n_most_qn=="100") {
        updateTextInput(session, inputId = "png_plot_height", value = 2500)
        updateTextInput(session, inputId = "pdf_plot_height", value = 25)
      }
      isolate(most_cor_headline<-paste0(input$n_most_qn," Most Correlative Genes in ",default_clade(),":"))
      # print(most_cor_headline)
    }
    
  })
  
  default_clade<-reactive({
    if(input$anlz_type=="qq"){
      return(input$default_clade_qq)
    }else if (input$anlz_type=="qn"){
      #write(input$default_clade_qn,"def_clade_text.txt")
      return(input$default_clade_qn)
    }
    
  })
  
  ########################################################################
  #################### create user NPP and cor matrix ####################
  
  # Returns a named list - each element is for one clade in 'relevant_clades'
  user_NPP_cor_all_clades<-reactive({
    if(input$anlz_type=="qq"){
      # print("Inside user_NPP_cor for qq")
      query_genes <- Query()
      clades_res <- lapply(relevant_clades, function(cl) {
        conserved_query_genes <- gene_conservation_dt[gene %in% query_genes & get(cl)==1, gene]
        if(length(conserved_query_genes) < 2)
          return(NULL)
        user_NPP<-NPP_mat[conserved_query_genes,(clades_json[[cl]]$inds+1)] #[[2]]]
        cor_NPP<-WGCNA::cor(t(user_NPP))
        clade_corr_mat <- cor_NPP
        clade_corr_mat[lower.tri(clade_corr_mat, diag = T)] <- 0
        clade_corr_mat[clade_corr_mat<correlation_T_for_network] <- 0
        clade_corr_mat[clade_corr_mat>=correlation_T_for_network] <- 1
        g <- graph_from_adjacency_matrix(clade_corr_mat)
        E(g)$Clade <- cl
        E(g)$label <- cl
        # E(g)$label_long <- cl
        clade_edges_dt <- as.data.table(igraph::as_data_frame(g, what = "edges"))
        
        return(clade_edges_dt)
      })
      names(clades_res) <- relevant_clades
      return(clades_res)
    } else if(input$anlz_type=="qn"){
      return(list())
    }
  })
  
  user_NPP_cor<-reactive({
    if(input$anlz_type=="qq"){
      # print("Inside user_NPP_cor for qq")
      user_NPP<-NPP_mat[Query(),(clades_json[[default_clade()]]$inds+1)] #[[2]]]
      length_NPP<-norm_length_mat[Query(),(clades_json[[default_clade()]]$inds+1)] #[[2]]]
      cor_NPP<-WGCNA::cor(t(user_NPP))
      # Removing non-conserved genes from the corr matrix:
      conserved_query_genes <- gene_conservation_dt[gene %in% Query() & get(default_clade())==1, gene]
      if(length(conserved_query_genes) < 2)
        conserved_cor_NPP<-NULL
      else
        conserved_cor_NPP<-WGCNA::cor(t(user_NPP[conserved_query_genes,]))
      #write.csv(Query(),"early_user_query_qq.csv", row.names = F)
      #write.csv(default_clade(),"early_def_clade_qq.csv", row.names = F)
      #write.csv(clades_json[[default_clade()]][[2]],"early_clade_json_qq.csv", row.names = F)
      #write.csv(user_NPP,"early_user_npp_qq.csv",row.names = F)
      
    }else if(input$anlz_type=="qn"){
      #write.csv(user_query()[[6]],"early_user_query.csv", row.names = F)
      #write.csv(default_clade(),"early_def_clade.csv", row.names = F)
      #write.csv(clades_json[[default_clade()]][[2]],"early_clade_json.csv", row.names = F)
      #write.csv(NPP_mat,"early_NPP_mat_test.csv",row.names = F)
      user_NPP<-NPP_mat[user_query()[[6]],(clades_json[[default_clade()]]$inds+1)] #[[2]]]
      length_NPP<-norm_length_mat[user_query()[[6]],(clades_json[[default_clade()]]$inds+1)] #[[2]]]
      #user_NPP<-NPP_mat[user_query()[[6]],clades_json[[default_clade()]][[2]]]
      #write.csv(user_NPP,"early_user_npp.csv",row.names = F)
      cor_NPP<-WGCNA::cor(t(user_NPP))
    }
    species_indices <- match(as.integer(colnames(length_NPP)), species_main_clades$taxid)
    species_clades <-species_main_clades[species_indices, clade]
    clades_f <- factor(species_clades, 
                       levels = rev(unique(species_clades)))
    upper_indices <- match(as.integer(colnames(length_NPP)), species_upper_clades$taxid)
    upper_clades <-species_upper_clades[upper_indices, clade]
    upper_clades_f <- factor(upper_clades, 
                             levels = rev(unique(upper_clades)))
    colnames(length_NPP) <- mapvalues(colnames(length_NPP), 
                                      from = as.character(species_dict$taxid), 
                                      to = species_dict$scientific_name, warn_missing = F)
    
    if(input$anlz_type=="qq")
      return(list(user_NPP,cor_NPP,length_NPP, clades_f, upper_clades_f, conserved_cor_NPP))
    else
      return(list(user_NPP,cor_NPP,length_NPP, clades_f, upper_clades_f))
  })
  
  ########################################################################
  ##################### heatmap titles ###################################
  default_cormap_user_title<-reactive({
    if(input$anlz_type=="qq"){
      return(input$default_cormap_user_title_qq)
    }else if (input$anlz_type=="qn"){
      return(input$default_cormap_user_title_qn)
    }
    
  })
  
  default_barmap_user_title<-reactive({
    if(input$anlz_type=="qq"){
      return(input$default_barmap_user_title_qq)
    }else if (input$anlz_type=="qn"){
      return(input$default_barmap_user_title_qn)
    }
    
  })
  
  ##################################################
  ############### default gene set calculation for the pipeline ##########
  
  ### Returns a list with 5 or 6 elements:
  ### 1: "dummy text"
  ### 2: 'gene_vector' without paralogs
  ### 3: A table with 'gene_vector' genes + paralogs details
  ### 4: 'gene_vector' = the input genes in 'qq'/ the N most correlated genes in 'qn'
  ### 5: 1 if 'gene_vector' contains no paralogs / 0 if it contains paralogs
  ### 6: (only in qn) c('gene_vector',single_gene_query)
  user_query<-reactive({
    if(input$anlz_type=="qq"){ ## query:query pathway
      comma_vec<-gsub(';|,|_|"|%|$|#|*|@'," ", input$user_genes_qq)
      gene_vector<-unlist(strsplit(comma_vec,split=" ",fixed=F))
      gene_vector<-toupper(gene_vector)
      gene_vector<-gene_vector[gene_vector>0]
      gene_vector<-unique(gene_vector)
      
    }else if(input$anlz_type=="qn"){
      single_gene_query<-clade_rank_anlz()[[6]] ## the single gene of query
      gene_vector <- most_cor_vector_qn()
      #write.csv(gene_vector,"early_gene_vector.csv")
    }
    
    ##################### Paralog filtering ################################
    log_table<-data.table("Gene"=LETTERS[1:length(gene_vector)],"Details"="A") ## initiate a DT to be saved at the end 
    log_table$Gene<-gene_vector ## insert the genes to the table 
    no_paralog_vector<-"A"
    #print("originial vector is: ")
    #print(gene_vec)
    
    for(gene in gene_vector){
      para_vec<-c(GC_paralogs$paralogSymbol[which(GC_paralogs$symbol==gene)]) ## create a vector of the paralogs for gene X
      if(length(para_vec)==0){
        # print("No known paralogs")
        log_table$Details[log_table$Gene==gene]<-capture.output(cat("",gene," has no known paralogs according to GeneCards"))
        no_paralog_vector<-c(no_paralog_vector,gene)
      }
      else if((sum(para_vec %in% no_paralog_vector))==0){
        no_paralog_vector<-c(no_paralog_vector,gene)
        count<-(sum(para_vec %in% gene_vector))
        log_table$Details[log_table$Gene==gene]<-capture.output(cat("",gene,"'s paralogs are: ",para_vec,";",count,"of them exist in the gene list"))
      }else{
        # print("there are synonyms!")
        count<-(sum(para_vec %in% gene_vector))
        log_table$Details[log_table$Gene==gene]<-capture.output(cat("",gene,"'s paralogs are: ",para_vec,";",count,"of them exist in the gene list"))
      }
      #print(no_paralog_vector[-1])
    }
    
    headline_text<-"dummy text"
    no_paralog_vector<-no_paralog_vector[-1]
    
    if(input$anlz_type=="qn"){
      gene_vec_and_query<-c(gene_vector,single_gene_query)
      if(length(no_paralog_vector)==length(gene_vector)){
        para_NOpara_length_compare<-1
        return(list(headline_text,no_paralog_vector,log_table,gene_vector,para_NOpara_length_compare,gene_vec_and_query))
      }else{
        para_NOpara_length_compare<-0
        return(list(headline_text,no_paralog_vector,log_table,gene_vector,para_NOpara_length_compare,gene_vec_and_query))
      }
    }else if(input$anlz_type=="qq"){
      if(length(no_paralog_vector)==length(gene_vector)){
        para_NOpara_length_compare<-1
        return(list(headline_text,no_paralog_vector,log_table,gene_vector,para_NOpara_length_compare))
      }else{
        para_NOpara_length_compare<-0
        return(list(headline_text,no_paralog_vector,log_table,gene_vector,para_NOpara_length_compare))
      }
    }
    
  })
  
  ########################################################################
  ################## simplifing user_query()[[2]] syntax #################
  
  Query<-reactive({
    unique(user_query()[[4]])
  })
  
  olo_clust<-reactive({
    cor_dist_mat<-as.dist((1-(user_NPP_cor()[[2]]))/2)
    cor_hclust<-hclust(cor_dist_mat,method="complete")
    ord_cor_hclust<-reorder(cor_hclust,cor_dist_mat,method="OLO")
  })
  
  conserved_olo_clust<-reactive({
    cor_dist_mat<-as.dist((1-(user_NPP_cor()[[6]]))/2)
    cor_hclust<-hclust(cor_dist_mat,method="complete")
    ord_cor_hclust<-reorder(cor_hclust,cor_dist_mat,method="OLO")
  })
  ##################################################
  #################### reactive item for correlation heatmaps#############
  
  correlation_heatmap<-reactive({
    if(input$btn_submit_qq>0 || input$btn_submit_qn>0){ ## only process data after submitting 
      # grid_params <- setup_colorbar_grid(x_start = 1.1, y_length = 0.5)#x_start = 1.2) #, y_length = 1.2)
      min_heatmap_h <- min_h_for_small_heatmap
      row_h <- row_h_for_small_heatmap
      
      if(input$anlz_type=="qn"){
        cor_NPP<-user_NPP_cor()[[2]]
        gene_vec<-user_query()[[6]]
        # print(gene_vec)
        row_anno<-rep("Result",length(gene_vec))
        names(row_anno)<-gene_vec
        row_anno[length(row_anno)]<-"Query"
        # print(row_anno)
        
        correlation_heat_map<-
          main_heatmap(cor_NPP,
                       colors=c("navyblue","blue","white","red"),
                       zmin=-1,
                       zmax=1,
                       name="Pearson r",
                       # colorbar_grid = grid_params,
                       show_colorbar = F,
                       layout = list(height = max(nrow(cor_NPP)*row_h, min_heatmap_h),
                                     font = list(size = 10)) #nrow(cor_NPP)*row_h)
          )%>%
          add_row_dendro(olo_clust()) %>%
          #add_col_clustering(olo_clust()) %>%
          add_col_dendro(olo_clust(), side = "bottom") %>%
          add_row_annotation(data.frame("Type"=row_anno),
                             colors = list("Type"=c("red","#dbdbdb")),
                             show_colorbar = F) %>%
          add_row_labels(side=c("right")) 
      }else{ # qq
        conserved_cor_NPP<-user_NPP_cor()[[6]] # corr matrix that contains only clade conserved genes!
        if(is.null(conserved_cor_NPP))
          return(NULL)
        correlation_heat_map<-
          main_heatmap(conserved_cor_NPP,
                       colors=c("navyblue","blue","white","red"),
                       zmin=-1,
                       zmax=1,
                       name="Pearson r",
                       # colorbar_grid = grid_params,
                       show_colorbar = F,
                       layout = list(height =  max(nrow(conserved_cor_NPP)*row_h, min_heatmap_h),
                                     font = list(size = 10)) #nrow(cor_NPP)*row_h)
          )%>%
          add_row_dendro(conserved_olo_clust()) %>%
          add_col_dendro(conserved_olo_clust(), side = "bottom") %>%
          add_row_labels(side=c("right")) 
      } # end if
      cormap_widget <- to_widget(correlation_heat_map)
      # Edit the htmlwidget object itself
      cormap_widget$height <- "100%"
      cormap_widget$x$config$displaylogo <- F
      cormap_widget$x$config$modeBarButtonsToRemove <- list(
        'sendDataToCloud',
        'autoScale2d',
        'lasso2d',
        'zoomIn2d',
        'zoomOut2d',
        'toggleSpikelines',
        'hoverClosestCartesian',
        'hoverCompareCartesian'
      )
      return(cormap_widget)#_widget)
    }### closing the if statment about submit button
  })### closing the reactive correlation heatmap
  
  ############# correlation heatmap for download #########################
  
  correlation_heatmap_for_download<-reactive({
    input$pop_cormap_qn 
    input$pop_cormap_qq
    cor_NPP<-user_NPP_cor()[[2]]
    
    if(input$anlz_type=="qn"){
      gene_vec<-user_query()[[6]]
      row_anno<-data.table("Dummy"=1:length(gene_vec),"Gene"="A","Type"="A")
      # print(row_anno)
      #print(gene_vec)
      #row_anno<-rep("Result",length(gene_vec))
      row_anno<-row_anno[,-1]
      # print(row_anno)
      row_anno$Type<-"Result"
      row_anno$Gene<-gene_vec
      row_anno$Type[length(gene_vec)]<-"Query"
      
      bar_ha_row <- HeatmapAnnotation(df=as.data.frame(row_anno[,2]), 
                                      col = list(Type=c("Query"="red", "Result"="#dbdbdb")),
                                      which = "row", show_legend = T, 
                                      name = "Type", show_annotation_name = T)
      
      correlation_heat_map<-
        Heatmap((cor_NPP), ##different from the input of barcode!! this one is correlation matrix, subsetted with the relevant genes. 
                cluster_rows = rev(olo_clust()), 
                cluster_columns = olo_clust(), 
                row_names_gp = gpar(fontsize = input$row_font_size),
                column_names_gp = gpar(fontsize = input$col_font_size),
                row_dend_reorder = F,
                column_dend_reorder = F,#this damned default function orders everything from scratch eventhough fed with a pre ordered hclust. therfore must be set to false. 
                col = colorRamp2(breaks = c(-1,(-(1/3)),(1/3),1), #lowest value here sets the threshold
                                 colors = c("navyblue","blue","white","red")),
                show_row_names = T, 
                name="Pearson r",
                column_title = input$plot_title,
                show_column_names = F)+bar_ha_row
    }else{
      correlation_heat_map<-
        Heatmap((cor_NPP), ##different from the input of barcode!! this one is correlation matrix, subsetted with the relevant genes. 
                cluster_rows = rev(olo_clust()), 
                cluster_columns = olo_clust(), 
                row_names_gp = gpar(fontsize = input$row_font_size),
                column_names_gp = gpar(fontsize = input$col_font_size),
                row_dend_reorder = F,
                column_dend_reorder = F,#this damned default function orders everything from scratch eventhough fed with a pre ordered hclust. therfore must be set to false. 
                col = colorRamp2(breaks = c(-1,(-(1/3)),(1/3),1), #lowest value here sets the threshold
                                 colors = c("navyblue","blue","white","red")),
                show_row_names = T, 
                name="Pearson r",
                column_title = input$plot_title,
                show_column_names = F)
      
    }
    return(correlation_heat_map)
    #}### closing the if statment about submit button
  })### closing the reactive correlation heatmap
  
  ########################################################################
  ########################### Barcode Heatmap ############################
  
  barcode_heatmap<-reactive({
    if(input$btn_submit_qq>0 || input$btn_submit_qn>0){ ## only process data after submitting 
      user_NPP<-user_NPP_cor()[[3]]
      clades_f <- user_NPP_cor()[[4]]
      upper_clades_f <- user_NPP_cor()[[5]]
      if(length(levels(clades_f)) > 0) {
        draw_clades_annotation <- T
        draw_upper_clade <- T
        clade_colors_vec <- mapvalues(levels(clades_f),
                                      from = main_clade_colors$clade,
                                      to = main_clade_colors$color,
                                      warn_missing = F)
        upper_clade_colors_vec <- mapvalues(levels(upper_clades_f),
                                            from = upper_clade_colors$clade,
                                            to = upper_clade_colors$color,
                                            warn_missing = F)
        if(length(clade_colors_vec)==1) {
          clades_f <- factor(str_remove(clades_f, "Other "),
                             levels = str_remove(levels(clades_f), "Other "))
          clade_colors_vec <- rep(clade_colors_vec, 2)
        }
        if(length(upper_clade_colors_vec)==1) {
          upper_clade_colors_vec <- rep(upper_clade_colors_vec, 2)
        } else if(length(upper_clade_colors_vec)==0) {
          draw_upper_clade <- F
        }
      } else {
        draw_clades_annotation <- F
      }
      # if(default_clade()!="Eukaryota"){
      #         bar_col_anno <-fread("Data/species_by_clades_new.csv")
      #         bar_col_anno$Clade<-as.factor(bar_col_anno$Clade)
      #         bar_col_anno$Clade<-factor(bar_col_anno$Clade,levels(bar_col_anno$Clade)[c(5,2,3,4,8,1,7,6)])
      #         bar_col_anno<-bar_col_anno[which(bar_col_anno$Clade=="Mammalia")]
      # }else {
      #         bar_col_anno <-fread("Data/species_by_clades_new.csv")
      #         #bar_col_anno <-fread("Data/updated_species_colors.csv")
      #         bar_col_anno$Clade<-as.factor(bar_col_anno$Clade)
      #         bar_col_anno$Clade<-factor(bar_col_anno$Clade,levels(bar_col_anno$Clade)[c(5,2,3,4,8,1,7,6)])
      # 
      # }
      min_heatmap_h <- min_h_for_large_heatmap
      row_h <- row_h_for_large_heatmap
      
      if(input$anlz_type=="qn"){
        gene_vec<-user_query()[[6]]
        # print(gene_vec)
        row_anno<-rep("Result",length(gene_vec))
        names(row_anno)<-gene_vec
        row_anno[length(row_anno)]<-"Query"
        # print(row_anno)
        user_NPP <- as.matrix(user_NPP) 
        #name="Z-Score"
        # grid_params <- setup_colorbar_grid(x_start = 1, nrows = 2, x_spacing = 0.09,
        #                                    y_spacing = 0.9, y_length = 0.7)
        barcode_heat_map<-
          main_heatmap((user_NPP), 
                       colors=c("aliceblue","royalblue4"),
                       zmin=0,
                       zmax=1,
                       name = "Conservation",
                       # colorbar_grid=grid_params,
                       show_colorbar = F,
                       layout = list(height = max(nrow(user_NPP)*row_h, min_heatmap_h)) #nrow(user_NPP)*row_h)
          ) %>%
          add_row_dendro(olo_clust()) %>%
          add_row_annotation(data.frame("Type"=row_anno),
                             colors = list("Type"=c("red","#dbdbdb")),
                             size = 0.03,
                             show_colorbar = F) %>%
          add_row_labels(side=c("right")) #%>%
        # add_col_annotation(annotation=as.data.frame(bar_col_anno[,2]),colors=
        #                            list("Clade"=c("#4d4d4d","#cd2626","#ff00ff","orange","#00ff7f","#87ceeb","black")),
        #                    side="top"
        # )
        if(draw_clades_annotation) {
          anno_size <- 1/(nrow(user_NPP)*1.5)
          
          if(draw_upper_clade) {
            # annotation_size_per_heatmap_length[min_l<= nrow(user_NPP) & max_l>=nrow(user_NPP),
            #                                               size]
            barcode_heat_map <- barcode_heat_map %>% add_col_annotation(data.frame("Clade"=clades_f,
                                                                                   "UpperClade"=upper_clades_f),
                                                                        colors = list("Clade"=clade_colors_vec,
                                                                                      "UpperClade"=upper_clade_colors_vec),
                                                                        size = anno_size,
                                                                        buffer = 0, inner_buffer=0,
                                                                        show_colorbar = F)
          } else {
            barcode_heat_map <- barcode_heat_map %>% add_col_annotation(data.frame("Clade"=clades_f),
                                                                        colors = list("Clade"=clade_colors_vec),
                                                                        size = anno_size,
                                                                        buffer = 0, inner_buffer=0,
                                                                        show_colorbar = F)
          }
        }
        
      } else { # qq
        # print("Inside barcode_heatmap and input$anlz_type is qq")
        user_NPP <- as.matrix(user_NPP)
        # color in red the non-conserved genes
        heatmap_genes <- rownames(user_NPP)
        conserved_NPP_cor <- user_NPP_cor()[[6]]
        if(is.null(conserved_NPP_cor)) # all genes are not conserved in clade
          non_conserved_genes <- heatmap_genes
        else
          non_conserved_genes <- heatmap_genes[!heatmap_genes %in% rownames(conserved_NPP_cor)]
        if(length(non_conserved_genes)>0) {
          shinyjs::show("non_conserved_comment_qq")
          heatmap_genes[heatmap_genes %in% non_conserved_genes] <- 
            paste0("<span style='color:red'>", non_conserved_genes, "</span>")
        } else {
          hide("non_conserved_comment_qq")
        }
        # grid_params <- setup_colorbar_grid(x_start = 1) #, y_length = 1)
        barcode_heat_map<-
          main_heatmap((user_NPP),
                       colors=c("aliceblue","royalblue4"),
                       zmin=0,
                       zmax=1,
                       # colorbar_grid=grid_params,
                       show_colorbar = F,
                       name="Conservation",
                       layout = list(height = max(nrow(user_NPP)*row_h, min_heatmap_h)) # nrow(user_NPP)*row_h)
          ) %>%
          add_row_dendro(olo_clust()) %>%
          add_row_labels(side=c("right"), ticktext=heatmap_genes) #%>%
        # add_col_annotation(annotation=as.data.frame(bar_col_anno[,2]),colors=
        #                           list("Clade"=c("yellow","#cd2626","#ff00ff","orange","#00ff7f","#87ceeb","black","white")),
        #                   side="top"
        # )
        if(draw_clades_annotation) {
          anno_size <- ifelse(nrow(user_NPP)<8, 1/(nrow(user_NPP)*2.5), 1/(nrow(user_NPP)*1.5))
          if(draw_upper_clade)
            barcode_heat_map <- barcode_heat_map %>% add_col_annotation(data.frame("Clade"=clades_f,
                                                                                   "UpperClade"=upper_clades_f),
                                                                        colors = list("Clade"=clade_colors_vec,
                                                                                      "UpperClade"=upper_clade_colors_vec),
                                                                        size = anno_size,
                                                                        buffer = 0, inner_buffer=0,
                                                                        show_colorbar = F)
          else
            barcode_heat_map <- barcode_heat_map %>% add_col_annotation(data.frame("Clade"=clades_f),
                                                                        colors = list("Clade"=clade_colors_vec),
                                                                        size = anno_size,
                                                                        buffer = 0, inner_buffer=0,
                                                                        show_colorbar = F)
        }
      }
      barmap_widget <- to_widget(barcode_heat_map)
      # Edit the htmlwidget object itself
      barmap_widget$x$config$displaylogo <- F
      barmap_widget$x$config$modeBarButtonsToRemove <- list(
        'sendDataToCloud',
        'autoScale2d',
        'lasso2d',
        'zoomIn2d',
        'zoomOut2d',
        'toggleSpikelines',
        'hoverClosestCartesian',
        'hoverCompareCartesian'
      )
      return(barmap_widget)
    }### closing the if statment about submit button
  })### closing the reactive barcode heatmap
  
  ########################################################################
  ################### barcode for download via complexheatmap ############
  barcode_heatmap_for_download<-reactive({
    input$pop_barmap_qn
    input$pop_barmap_qq
    
    user_NPP<-user_NPP_cor()[[3]]
    clades_f <- user_NPP_cor()[[4]]
    upper_clades_f <- user_NPP_cor()[[5]]
    if(length(levels(clades_f)) > 0) {
      draw_clades_annotation <- T
      draw_upper_clade <- T
      clade_colors_vec <- mapvalues(levels(clades_f),
                                    from = main_clade_colors$clade,
                                    to = main_clade_colors$color,
                                    warn_missing = F)
      upper_clade_colors_vec <- mapvalues(levels(upper_clades_f),
                                          from = upper_clade_colors$clade,
                                          to = upper_clade_colors$color,
                                          warn_missing = F)
      if(length(clade_colors_vec)==1) {
        clades_f <- factor(str_remove(clades_f, "Other "),
                           levels = str_remove(levels(clades_f), "Other "))
      }
      names(clade_colors_vec) <- levels(clades_f)
      names(upper_clade_colors_vec) <- levels(upper_clades_f)
      if(length(upper_clade_colors_vec)==0) {
        # only one level clades annotation
        bar_ha_col <- HeatmapAnnotation(which = "column", na_col = "white",
                                        annotation_name_side = "left",
                                        df=data.table(Clade=clades_f), 
                                        col = list(Clade=clade_colors_vec),
                                        annotation_legend_param = list(
                                          # need to reverse because it's reversed for the interactive heatmap..
                                          Clade=list(at = rev(names(clade_colors_vec)))
                                        ))
      } else {
        # two clade annotations
        bar_ha_col <- HeatmapAnnotation(which = "column", na_col = "white",
                                        annotation_name_side = "left",
                                        df=data.table(UpperClade=upper_clades_f,
                                                      Clade=clades_f), 
                                        col = list(UpperClade=upper_clade_colors_vec,
                                                   Clade=clade_colors_vec),
                                        annotation_legend_param = list(
                                          # need to reverse because it's reversed for the interactive heatmap..
                                          UpperClade=list(at = rev(names(upper_clade_colors_vec))),
                                          Clade=list(at = rev(names(clade_colors_vec)))
                                        ))
      }
      
    } else {
      draw_clades_annotation <- F
    }
    ###
    
    scaled_user_npp<- as.matrix(user_NPP) #t(scale(t(user_NPP))) why was the scaling done??
    
    hm_color <- colorRamp2(breaks = c(0,1),
                           colors = c("aliceblue","royalblue4"))
    
    if(input$anlz_type=="qn"){
      
      gene_vec<-user_query()[[6]]
      row_anno<-data.table("Dummy"=1:length(gene_vec),"Gene"="A","Type"="A")
      # print(row_anno)
      row_anno<-row_anno[,-1]
      # print(row_anno)
      row_anno$Type<-"Result"
      row_anno$Gene<-gene_vec
      row_anno$Type[length(gene_vec)]<-"Query"
      
      bar_ha_row <- HeatmapAnnotation(df=as.data.frame(row_anno[,2]), 
                                      col = list(Type=c("Query"="red","Result"="#dbdbdb")),
                                      which = "row", show_legend = T,
                                      name = "Type", show_annotation_name = T)
      
      if(draw_clades_annotation)
        barcode_heat_map<-
        Heatmap(scaled_user_npp, ##different from the input of barcode!! this one is correlation matrix, subsetted with the relevant genes. 
                cluster_rows = rev(olo_clust()), 
                cluster_columns = FALSE, 
                row_dend_reorder = F,
                row_names_gp = gpar(fontsize = input$row_font_size),
                column_names_gp = gpar(fontsize = input$col_font_size),
                #col = colorRamp2(breaks = c(-2.5,2.5),
                #         colors = c("white","navyblue"))
                col = hm_color, na_col = "white",
                show_row_names = T, 
                name="Conservation", #"Z-Score",
                show_column_names = F,
                right_annotation = bar_ha_row, # does not work on icore - probably because old version of ComplexHeatmap!
                top_annotation = bar_ha_col,
                column_title = input$plot_title) # + bar_ha_row
      else
        barcode_heat_map<-
        Heatmap(scaled_user_npp, ##different from the input of barcode!! this one is correlation matrix, subsetted with the relevant genes. 
                cluster_rows = rev(olo_clust()), 
                cluster_columns = FALSE, 
                row_dend_reorder = F,
                row_names_gp = gpar(fontsize = input$row_font_size),
                # column_names_gp = gpar(fontsize = input$col_font_size),
                #col = colorRamp2(breaks = c(-2.5,2.5),
                #         colors = c("white","navyblue"))
                col = hm_color, na_col = "white",
                show_row_names = T, 
                name="Conservation", #"Z-Score",
                show_column_names = F,
                right_annotation = bar_ha_row, # does not work on icore - probably because old version of ComplexHeatmap!
                column_title = input$plot_title) # + bar_ha_row
    }else { # qq - multiple genes
      barcode_heat_map<-
        Heatmap(scaled_user_npp, ##different from the input of barcode!! this one is correlation matrix, subsetted with the relevant genes. 
                cluster_rows = rev(olo_clust()), 
                cluster_columns = FALSE, 
                row_dend_reorder = F,
                row_names_gp = gpar(fontsize = input$row_font_size),
                # column_names_gp = gpar(fontsize = input$col_font_size),
                # I think it's an error - should be quantile of the scaled matrix - Idit 062022
                # col = colorRamp2(breaks = c(quantile(user_NPP, 0.05),quantile(user_NPP, 0.95)), 
                #                  colors = c("aliceblue","royalblue4")),
                col = hm_color, na_col = "white",
                show_row_names = T, 
                name="Conservation", # "Z-Score",
                show_column_names = F,
                #top_annotation = bar_ha_col,
                column_title = input$plot_title)
      if(draw_clades_annotation)
        barcode_heat_map <- bar_ha_col %v% barcode_heat_map 
    }
    
    return(barcode_heat_map)
    #) ## close isolate 
  })### closing the reactive barcode heatmap
  
  rank_plot_heatmap_qn<-reactive({
    
    full_tab<-clade_rank_anlz()[[7]]
    results_tab<-full_tab[1:30,-c("Gene","CladeOScope<br/>Score")] ## this takes the columns of relveant clades without the gene and integrated score etc
    #write.csv(results_tab,"results_tab_test.csv",row.names = F)
    rownames(results_tab)<-full_tab$Gene[1:nrow(results_tab)]
    colnames(results_tab)<-relevant_clades
    #colnames(results_tab)<-relevant_clades<-as.character(expression(Eukaryota,Primates,Mammalia,Chordata,Fungi,Viridiplantae,Alveolata)) ##clades to use in the analysis
    results_tab<-as.matrix(results_tab)
    rownames(results_tab)<-full_tab$Gene[1:nrow(results_tab)]
    results_tab[results_tab==-1]<-101
    #write.csv(results_tab,"results_tab_test2.csv",row.names = T)
    Clades<-as.data.frame(relevant_clades)
    colnames(Clades)<-"Clade"
    bar_ha_col <- HeatmapAnnotation(df=as.data.frame(Clades), col = list(Clade = all_color_vec),
                                    
                                    which = "column", show_legend = T,
                                    #annotation_legend_param = list(direction = "horizontal")
                                    annotation_legend_param = list(
                                      Clade = list( ## this has to have the same name as the annotation column! so "Clade" for this case
                                        title_gp = gpar(fontsize = 14), 
                                        labels_gp = gpar(fontsize = 12),
                                        title_position = "topleft",
                                        nrow=1))
                                    
    )
    
    rank_heat_map<-
      Heatmap(results_tab, ##different from the input of barcode!! this one is correlation matrix, subsetted with the relevant genes. 
              cluster_rows = T, 
              cluster_columns = FALSE, 
              show_row_dend = F,
              row_names_gp = gpar(fontsize = input$row_font_size),
              row_dend_reorder = F,
              col = colorRamp2(breaks = c(0,100), 
                               colors = c("brown","white")),
              show_row_names = T, 
              name="Score",
              show_column_names = F,
              top_annotation = bar_ha_col,
              #heatmap_legend_param = list(direction = "horizontal")
              heatmap_legend_param = list(
                legend_direction = "horizontal", 
                title_gp = gpar(fontsize = 14), 
                labels_gp = gpar(fontsize = 12), 
                nrow=1,
                title_position = "lefttop",
                legend_width = unit(5, "cm")
              )
              
      )#,
    #column_title = "Top gene scores by clades")
    
    return(rank_heat_map)
    
  })
  
  ########################################################################
  #################### Random Significance Statistics ####################
  rnd_sig_statistics <- reactive({
    if(input$checkbox_rnd_sig==0) return(NULL)
    
    # Get query data
    rnd_bound_dt <- data.table("Clade"=character(), "query_score"=numeric(), 
                               "p_value"=numeric(), "num_genes"=integer())
    
    clades_to_remove <- character(0)
    
    for(i_clade in clades_for_random) {
      # Calculate correlation only for query genes conserved in i_clade
      query_genes <- Query()
      query_genes <- gene_conservation_dt[gene %in% query_genes & get(i_clade)==1, gene]
      
      # Continue only if more than significance_min_genes_T genes left
      if(length(query_genes) < significance_min_genes_T) {
        clades_to_remove <- c(clades_to_remove, i_clade)
        next
      }
      
      set_size <- length(query_genes)
      
      # Get random data for this clade and set size
      if(set_size >= 3 && set_size <= 50) {
        clade_rnd_data <- rnd_sig_db[group_size==set_size & Clade==i_clade, ]
      } else if(set_size >= 51 && set_size <= 100) {
        clade_rnd_data <- rnd_sig_db_51[group_size==set_size & Clade==i_clade, ]
      } else {
        next
      }
      
      # Calculate query score based on selected metric
      clade_cor_mat <- WGCNA::cor(t(NPP_mat[query_genes, as.character(random_clade_species[[i_clade]])]))
      
      if(input$rnd_sig_type == "Cluster_S") {
        query_score <- cluster_score(clade_cor_mat, height_filt)
        random_scores <- clade_rnd_data$Cluster_S
      } else {
        correlations_vec <- clade_cor_mat[upper.tri(clade_cor_mat, diag=F)]
        user_threshold <- gsub("\\.", "", input$rnd_sig_thresh)
        user_threshold <- paste0(user_threshold, "min")
        query_score <- 1 - (ecdf(correlations_vec)(as.numeric(input$rnd_sig_thresh)))
        random_scores <- clade_rnd_data[[user_threshold]]
      }
      
      # Calculate empirical p-value (proportion of random scores >= query score)
      p_value <- sum(random_scores >= query_score) / length(random_scores)
      
      rnd_bound_dt <- rbind(rnd_bound_dt, 
                           data.table(Clade=i_clade, 
                                     query_score=query_score,
                                     p_value=p_value,
                                     num_genes=set_size))
    }
    
    if(nrow(rnd_bound_dt) == 0) return(NULL)
    
    # Apply FDR correction (Benjamini-Hochberg)
    rnd_bound_dt$fdr <- p.adjust(rnd_bound_dt$p_value, method="BH")
    
    # Add significance indicators
    rnd_bound_dt$significant <- ifelse(rnd_bound_dt$fdr < 0.01, "**", 
                                      ifelse(rnd_bound_dt$fdr < 0.05, "*", ""))
    
    return(rnd_bound_dt)
  })
  
  ########################################################################
  ############################# Random Significance ######################
  rnd_sig<-reactive({
    #input$rnd_plot_type
    #if(1){
    #if(input$radio_rnd_sig=="do_rnd_sig"){
    
    rnd_bound_dt<-data.table("Clade"=1,"Min"=1,"Max"=1,"Mean"=1,"Median"=1,"09min"=1,"085min"=1,"08min"=1,"075min"=1,"07min"=1,"065min"=1,"Cluster_S"=1,"Color"=1,
                             "Size"=1, "Alpha"=1,"Fill"=1,"group_size"=1)
    # Ginterest_dt<-data.table("Clade"=1,"Min"=1,"Max"=1,"Mean"=1,"Median"=1,"09min"=1,"085min"=1,"08min"=1,"075min"=1,"07min"=1,"065min"=1,"Cluster_S"=1,"Color"=1,"Size"=1, "Alpha"=1,"Fill"=1,"group_size"=1)
    tmp_dt<-data.table("Clade"=1,"Min"=1,"Max"=1,"Mean"=1,"Median"=1,"09min"=1,"085min"=1,"08min"=1,"075min"=1,"07min"=1,"065min"=1,"Cluster_S"=1,"Color"=1,"Size"=1, "Alpha"=1,"Fill"=1,"group_size"=1)
    # set_size<-length(Query())
    # #relevant_clades<-as.character(expression(Eukaryota,Primates,Mammalia,Chordata,Fungi,Viridiplantae,Alveolata)) ##clades to use in the analysis
    # 
    # if(set_size>=3 && set_size<=50){
    #   rnd_bound_dt<-rnd_sig_db[rnd_sig_db$group_size==set_size]
    # }else if(set_size>=51 && set_size<=100){
    #   rnd_bound_dt<-rnd_sig_db_51[rnd_sig_db_51$group_size==set_size]
    # }
    #rnd_bound_dt<-rnd_sig_db_03[rnd_sig_db_03$group_size==set_size]
    #rnd_bound_dt<-rnd_sig_db_04[rnd_sig_db_04$group_size==set_size]
    
    clades_to_remove <- character(0)
    
    clade_num_of_genes <- data.table(Clade=clades_for_random, num_of_genes=0)
    # Create black diamonds for the query genes
    for(i_clade in clades_for_random){# relevant_clades){
      
      # calculate the correlation only for query genes that are conserved in "i_clade"
      query_genes <- Query()
      query_genes <- gene_conservation_dt[gene %in% query_genes & get(i_clade)==1, gene]
      # Continue only if more than significance_min_genes_T  genes left
      if(length(query_genes) < significance_min_genes_T) {
        clades_to_remove <- c(clades_to_remove, i_clade)
        next
      }
      set_size <- length(query_genes)
      clade_num_of_genes[Clade==i_clade, num_of_genes:=set_size]
      # Get the clade random data for the correct gene set size (after removing the non-conserved genes)
      if(set_size>=3 && set_size<=50){
        clade_rnd_data<-rnd_sig_db[group_size==set_size & Clade==i_clade, ]
      }else if(set_size>=51 && set_size<=100){
        clade_rnd_data<-rnd_sig_db_51[group_size==set_size & Clade==i_clade, ]
      }
      rnd_bound_dt<-rbind(rnd_bound_dt, clade_rnd_data)       
      clade_cor_mat<-WGCNA::cor(t(NPP_mat[Query(), as.character(random_clade_species[[i_clade]])])) #clades_json[[i_clade]][[2]]]))
      
      #clade_dist_mat<-as.dist((1- clade_cor_mat)) ## this has to be coordinated with the other calculations of dist!!!
      #Gin_hclust<-hclust(clade_dist_mat, method ="complete")
      #ord_Gin_hclust<-reorder(Gin_hclust,clade_dist_mat,method = "OLO")
      
      tmp_dt$Cluster_S<-cluster_score(clade_cor_mat,height_filt)
      # clade_cor_mat<-clade_cor_mat[upper.tri(clade_cor_mat,diag = F)]
      correlations_vec<-clade_cor_mat[upper.tri(clade_cor_mat,diag = F)]
      
      #clade_cor_mat<-clade_cor_mat[clade_cor_mat>0]
      #clade_cor_mat[lower.tri(clade_cor_mat)]<-NA #eliminate the redundant correlations
      #diag(clade_cor_mat)<-NA #eliminate gene vs itself correlations
      # clade_melt<-melt(as.data.table(clade_cor_mat),na.rm=T,value.name="Correlation")
      # clade_melt<-as.data.table(clade_melt,stringsAsFactors=F)
      #print((head(clade_melt)))
      tmp_dt$Clade<-i_clade
      
      tmp_dt$Min<-min(correlations_vec)
      tmp_dt$Max<-max(correlations_vec)
      tmp_dt$Mean<-mean(correlations_vec)
      tmp_dt$Median<-median(correlations_vec)
      tmp_dt$`09min`<-(1-(ecdf(correlations_vec)(0.900000000)))
      tmp_dt$`085min`<-(1-(ecdf(correlations_vec)(0.850000000)))
      tmp_dt$`08min`<-(1-(ecdf(correlations_vec)(0.800000000)))
      tmp_dt$`075min`<-(1-(ecdf(correlations_vec)(0.750000000)))
      tmp_dt$`07min`<-(1-(ecdf(correlations_vec)(0.700000000)))
      tmp_dt$`065min`<-(1-(ecdf(correlations_vec)(0.650000000)))
      tmp_dt$Size<-Ginterest_dot_size ## will be used as the size of the dots in the plot 
      tmp_dt$Fill<-"black"
      tmp_dt$Alpha<-1
      tmp_dt$Color<-"black"
      
      # Ginterest_dt<-rbind(Ginterest_dt,tmp_dt)
      rnd_bound_dt<-rbind(rnd_bound_dt,tmp_dt)       
    }
    clades_to_keep <- clades_for_random[!clades_for_random %in% clades_to_remove]
    clade_num_of_genes <- clade_num_of_genes[Clade %in% clades_to_keep,]
    
    # Create cyan diamonds for the KrebsG_fit gene set
    for(i_clade in clades_to_keep){
      clade_conserved_genes <- gene_conservation_dt[get(i_clade)==1, gene]
      # the length_fit depends on num of query genes that are conserved in i_clade
      query_genes <- intersect(Query(), clade_conserved_genes)
      KrebsG_conserved <- intersect(KrebsG, clade_conserved_genes)
      # If not enough KrebsG genes are conserved in the clade -> don't show the KrebsG at all for that clade
      if(length(KrebsG_conserved) < significance_min_genes_T)
        next
      length_fit<-(length(query_genes)-length(KrebsG_conserved))
      if(length_fit<=0){
        KrebsG_fit<-KrebsG_conserved
      }else{
        # sample only from the clade conserved genes
        rnd_fit_indx<-sample.int(length(clade_conserved_genes), length_fit) #nrow(NPP_mat),length_fit)
        rnd_fit_genes<-clade_conserved_genes[rnd_fit_indx] #rownames(NPP_mat)[rnd_fit_indx]
        KrebsG_fit<-c(KrebsG_conserved,rnd_fit_genes)
      }
      clade_cor_mat<-WGCNA::cor(t(NPP_mat[KrebsG_fit, as.character(random_clade_species[[i_clade]])]))
      
      tmp_dt$Cluster_S<-cluster_score(clade_cor_mat,height_filt)
      correlations_vec<-clade_cor_mat[upper.tri(clade_cor_mat,diag = F)]
      
      tmp_dt$Clade<-i_clade
      tmp_dt$Min<-min(correlations_vec)
      tmp_dt$Max<-max(correlations_vec)
      tmp_dt$Mean<-mean(correlations_vec)
      tmp_dt$Median<-median(correlations_vec)
      tmp_dt$`09min`<-(1-(ecdf(correlations_vec)(0.900000000)))
      tmp_dt$`085min`<-(1-(ecdf(correlations_vec)(0.850000000)))
      tmp_dt$`08min`<-(1-(ecdf(correlations_vec)(0.800000000)))
      tmp_dt$`075min`<-(1-(ecdf(correlations_vec)(0.750000000)))
      tmp_dt$`07min`<-(1-(ecdf(correlations_vec)(0.700000000)))
      tmp_dt$`065min`<-(1-(ecdf(correlations_vec)(0.650000000)))
      tmp_dt$Size<-Ginterest_dot_size ## will be used as the size of the dots in the plot
      #cut<-cutree(ord_KrebsG_hclust,h=clust_height)
      #Ncluster<-max(cut)
      #tmp_dt$Cluster_S<-Ncluster#(1/Ncluster)
      tmp_dt$Alpha<-1
      tmp_dt$Color<-"black"
      tmp_dt$Fill<-"cyan"
      rnd_bound_dt<-rbind(rnd_bound_dt,tmp_dt)
    }
    
    # Remove the clades where the query genes are not conserved:
    rnd_bound_dt <- rnd_bound_dt[!Clade %in% clades_to_remove]
    
    # Remove the first "dummy" row:
    rnd_bound_dt<-rnd_bound_dt[-1,]
    
    rnd_bound_dt$Data_type<-"Random"
    rnd_bound_dt$Data_type[which(rnd_bound_dt$Fill=="cyan")]<-"Control"
    rnd_bound_dt$Data_type[which(rnd_bound_dt$Fill=="black")]<-"Query"
    
    rnd_dt<-subset(rnd_bound_dt,Data_type=="Random")
    query_dt<-subset(rnd_bound_dt,Data_type!="Random")
    num_of_genes_dt<-query_dt[Data_type=="Query", ]
    num_of_genes_dt$Label <- clade_num_of_genes$num_of_genes
    
    positions <- unique(rnd_bound_dt$Clade) # clades_for_random
    
    q<-ggplot()+#rnd_bound_dt,aes(y=rnd_bound_dt[[input$rnd_sig_type]],
      #x=Clade))+#,fill=rnd_bound_dt$Fill))+
      #ggtitle(input$rnd_plot_type)+ ## this row is only to make the plot update when switching plot type 
      ggtitle(input$plot_title)+ 
      scale_x_discrete(limits=positions,
                       labels=random_nice_clade_names[positions])+
      
      geom_point(data=rnd_dt,aes(x=Clade,y=rnd_dt[[rnd_sig_labs_y()[[3]]]],size=Size,alpha=Alpha,fill=Fill),stroke=0.3,shape=21,position = position_jitter(height=0))+
      geom_point(data=query_dt,aes(x=Clade,y=query_dt[[rnd_sig_labs_y()[[3]]]],size=Size,alpha=Alpha,fill=Fill),stroke=0.5,shape=23, show.legend = T) +#,position = "jitter")+
      geom_label(data=num_of_genes_dt, 
                 aes(x=Clade, y=num_of_genes_dt[[rnd_sig_labs_y()[[3]]]],
                     label=Label, color="black"),
                 nudge_x = 0.3) +
      # box.padding   = 0.35, point.padding = 0.5, force=70, 
      # segment.color = "grey50") +
      
      labs(y = rnd_sig_labs_y()[[1]], face="bold",size=(rnd_sig_labs_y()[[2]])) +
      #print("passed labs")
      labs(x = "Clade", face="bold",size=60) +
      #        print("passed labsx")
      #q+
      scale_fill_identity(name=NULL,
                          labels=c("Query", "Control (Krebs)"), #paste0("Random (", random_nice_clade_names[positions], ")")),
                          guide=guide_legend(override.aes = list(size=3,
                                                                 # alpha=c(1, 1, rep(0.4, length(positions))),
                                                                 shape=c(23, 23))), # rep(21, length(positions))))),
                          breaks=c("black", "cyan")) + #, random_clade_colors[positions])) +
      scale_color_manual(name=NULL,
                         values = c("black"),
                         labels = c("#Conserved\nQuery Genes"),
                         guide=guide_legend(override.aes = list(shape=NA))) +
      #"slateblue3","firebrick3","magenta1","orange","springgreen","skyblue2")) +
      # labels=c("Query","Random (Eukaryota)","Random (Primates)","Random (Mammalia)","Random (Chordata)","Random (Fungi)","Random (Viridiplantae)","Random (Alveolata)"),guide=guide_legend(override.aes = list(size=3,alpha=1,shape=c(21,21,21,21,21,21,21,21))),
      # breaks=c("black","slateblue3","gray30","firebrick3","magenta1","orange","springgreen","skyblue2")) +
      
      # scale_alpha_manual(name="Opacity",
      #                    labels=c("Query_Control","Random"),values=c(1,0.5)) +
      # scale_size_manual(name="Size",
      #                   labels=c("Query_Control","Random"),values=c(Ginterest_dot_size,2)) +
      # scale_shape_manual(name="Shape",values = c("Query"=23,"Random"=21),guide = "legend")+
      guides(size="none",alpha="none",
             fill = guide_legend(order = 1), 
             color = guide_legend(order = 2))+
      #labs(title = "Random significance plot", face="bold",size=60, hjust=0.5) +
      theme(panel.grid.major = element_blank(),
            panel.grid.minor = element_blank(),
            panel.background = element_blank(),
            axis.title.y = element_text(size=(rnd_sig_labs_y()[[2]]), angle = 90),
            axis.title.x = element_text(size=(15)),#, angle = 90),
            axis.line.y = element_line(colour = "black"),
            axis.line.x = element_line(colour = "black"),
            #axis.title.x=element_blank(),
            axis.text.x=element_text(size=(input$col_font_size),
                                     angle=45, hjust = 1),
            axis.text.y=element_text(size=(input$row_font_size)),
            axis.ticks.x=element_blank(),
            plot.title = element_text(hjust = 0.5),
            legend.text=element_text(size=rel(1.2)))
    #print(rnd_sig_plot)
    #dev.off()
    #rnd_sig_plot_list<-c(rnd_sig_plot_list,rnd_sig_plot)
    #}else if(input$rnd_plot_type=="violin"){
    # myguide <- guide_legend(override.aes = list(color = NA))
    qviolin<-ggplot()+#rnd_bound_dt,aes(y=rnd_bound_dt[[input$rnd_sig_type]],
      #x=Clade))+#,fill=rnd_bound_dt$Fill))+
      ggtitle(input$plot_title)+ 
      scale_x_discrete(limits=positions,
                       labels=random_nice_clade_names[positions])+
      #geom_violin()
      geom_violin(data=rnd_dt,aes(x=Clade,y=rnd_dt[[rnd_sig_labs_y()[[3]]]],fill=Fill),show.legend = F)+
      geom_point(data=query_dt,aes(x=Clade,y=query_dt[[rnd_sig_labs_y()[[3]]]],size=Size,alpha=Alpha,fill=Fill),stroke=0.5,shape=23, show.legend = T)+#,position = "jitter")+
      
      scale_fill_identity(name=NULL,
                          labels=c("Query", "Control (Krebs)"), #paste0("Random (", random_nice_clade_names[positions], ")")),
                          guide=guide_legend(override.aes = list(size=3,
                                                                 # alpha=c(1, 1, rep(0.4, length(positions))),
                                                                 shape=c(23, 23))), #rep(22, length(positions))))),
                          breaks=c("black", "cyan")) + #, random_clade_colors[positions])) +
      #"slateblue3","firebrick3","magenta1","orange","springgreen","skyblue2")) +
      # labels=c("Query","Random (Eukaryota)","Random (Primates)","Random (Mammalia)","Random (Chordata)","Random (Fungi)","Random (Viridiplantae)","Random (Alveolata)"),guide=guide_legend(override.aes = list(size=3,alpha=1,shape=c(21,22,22,22,22,22,22,22))),
      # breaks=c("black","slateblue3","gray30","firebrick3","magenta1","orange","springgreen","skyblue2")) +
      # scale_alpha_manual(name="Opacity",
      #                    labels=c("Query_Control","Random"),values=c(1,0.5)) +
      # scale_size_manual(name="Size",
      #                   labels=c("Query_Control","Random"),values=c(Ginterest_dot_size,2)) +
      # scale_shape_manual(name="Shape",values = c("Query"=23),guide = "legend")+
      guides(size="none",alpha="none")+
      labs(y = rnd_sig_labs_y()[[1]], face="bold",size=(rnd_sig_labs_y()[[2]])) +
      #print("passed labs")
      labs(x = "Clade", face="bold",size=60) +
      theme(panel.grid.major = element_blank(),
            panel.grid.minor = element_blank(),
            panel.background = element_blank(),
            axis.title.y = element_text(size=(rnd_sig_labs_y()[[2]]), angle = 90),
            axis.title.x = element_text(size=(15)),#, angle = 90),
            axis.line.y = element_line(colour = "black"),
            axis.line.x = element_line(colour = "black"),
            #axis.title.x=element_blank(),
            #axis.text.x=element_blank(),
            axis.text.x=element_text(size=(input$col_font_size),
                                     angle=45, hjust = 1),
            axis.text.y=element_text(size=(input$row_font_size)),
            axis.ticks.x=element_blank(),
            plot.title = element_text(hjust = 0.5),
            legend.text=element_text(size=rel(1.2)))
    #q<-ggplot(test,aes(factor(test$Clade),test$`065min`))
    #q + geom_violin()
    
    # } # for(p in
    
    if(input$rnd_plot_type=="scatter"){
      return(q)        
    }else if(input$rnd_plot_type=="violin"){
      return(qviolin)
    }else{
      qcombined<-q
      qcombined$layers<-append(qcombined$layers,geom_violin(data=rnd_dt,aes(x=Clade,y=rnd_dt[[rnd_sig_labs_y()[[3]]]])),1)
      #qcombined<-qcombined+geom_point(data=query_dt,aes(x=Clade,y=query_dt[[rnd_sig_labs_y()[[3]]]],size=Is_Rnd,alpha=Is_Rnd,fill=Fill),stroke=0.5,shape=23, show.legend = F)+#,position = "jitter")+
      
      return(qcombined)
    }
    
    #}
  })
  
  rnd_sig_labs_y<-reactive({
    if(input$rnd_sig_type!="Cluster_S"){
      user_threshold<-gsub("\\.","",input$rnd_sig_thresh)
      user_threshold<-paste0(user_threshold,"min")
      return(list("Fraction of co-evolved gene pairs",15,user_threshold))
    }else if (input$rnd_sig_type=="Cluster_S"){
      return(list("Cluster Score",15,"Cluster_S"))
    }
  })
  ########################################################################
  #################### clade and rank table for 1 gene ###################
  clade_rank_anlz_query<-reactive({
    input$btn_submit_qn
    #gene_vec<-unlist(strsplit(input$user_genes_qn,split=" ",fixed=F))
    #gene_vec<-gene_vec[1]
    #cat(input$user_genes_qn())
    
    comma_vec<-gsub(';|,|_|"|%|$|#|*|@'," ", input$user_genes_qn,fixed = F)
    comma_vec<-unlist(comma_vec)
    #print(comma_vec)
    validation_gene_vector<-unlist(strsplit(comma_vec,split=" ",fixed=F))
    validation_gene_vector<-toupper(validation_gene_vector)
    query_single_gene<-validation_gene_vector[1]
    # print(paste0("this is query single gene ",query_single_gene))
    isolate(return(query_single_gene))
  })
  
  clade_rank_anlz<-reactive({
    input$btn_submit_qn
    isolate(query_single_gene<-clade_rank_anlz_query())
    query_single_gene<-toupper(query_single_gene)
    
    # Changed to support gene score bins
    gene_bin_details <- gene_bin_details[gene==query_single_gene, c(bin_file, start_row, end_row)]
    gene_bin_dt <- fread(gene_bin_details[1])
    start_row <- gene_bin_details[2]
    end_row <- gene_bin_details[3]
    bound_cld_rnk_tab<- gene_bin_dt[start_row:end_row,]
    # TBD: Order the clades as in the vector relevant_clades:
    # colnames(bound_cld_rnk_tab[,-c("Gene","CladeOScope<br>Score")])
    
    # path_to_gene<-paste0("Data/New_method_data/batches/",query_single_gene,".csv")
    # bound_cld_rnk_tab<-fread(path_to_gene)
    
    #Order the clades
    setcolorder(bound_cld_rnk_tab, neworder = c("symbol", "Score", relevant_clades))
    # colnames(bound_cld_rnk_tab)[colnames(bound_cld_rnk_tab)=="symbol"]<-"Gene"
    setnames(bound_cld_rnk_tab, old = "symbol", new = "Gene")
    bound_cld_rnk_tab$Gene<-toupper(bound_cld_rnk_tab$Gene)
    # Removed, it is being done in "create_gene_file_bins.R"
    # bound_cld_rnk_tab$Score <- round(bound_cld_rnk_tab$Score, 2)
    setnames(bound_cld_rnk_tab, old = "Score", new = "CladeOScope<br/>Score")
    
    # Added by Idit 1/2023: Hide clades with all "NA"
    cols_to_remove <- character()
    for(col_name in colnames(bound_cld_rnk_tab[,-c("Gene","CladeOScope<br/>Score")])){
      if(all(is.na(bound_cld_rnk_tab[ ,..col_name])))
        cols_to_remove <- c(cols_to_remove, col_name)
    }
    seleceted_clade <- input$default_clade_qn
    if(length(cols_to_remove)>0) {
      updateRadioButtons(session, "default_clade_qn", inline = T,
                         choices = relevant_clades[!relevant_clades %in% cols_to_remove],
                         selected = seleceted_clade)
      
    } else {
      updateRadioButtons(session, "default_clade_qn", inline = T,
                         choices = c(relevant_clades), selected = seleceted_clade)
    }
    
    # Removed, it is being done in "create_gene_file_bins.R"
    # order_colnames<-c("Gene","CladeOScope<br/>Score","Eukaryota", "Chordata", "Mammalia", "Archelosauria", "Ecdysozoa","Nematoda","Arthropoda", "Platyhelminthes",
    #                   "Alveolata", "Stramenopiles",
    #                   "Fungi","Fungi_Incertae_Sedis","Ascomycota","Basidiomycota",
    #                   "Viridiplantae", "Liliopsida", "Eudicotyledons")
    # 
    # bound_cld_rnk_tab<-bound_cld_rnk_tab[,..order_colnames]
    
    url_agg_bound2<-bound_cld_rnk_tab
    for(j in 1:nrow(url_agg_bound2)){
      gene_j<-url_agg_bound2$Gene[j]
      gene_url <- paste0("https://www.genecards.org/cgi-bin/carddisp.pl?gene=",gene_j)
      gene_ref <- paste0("<a href='",gene_url, "' target='_blank'>",gene_j,"</a>")
      url_agg_bound2$Gene[j]<-gene_ref
    }
    #names(url_agg_bound2)[names(url_agg_bound2)=="Score"]<-"Integrated_Score"
    
    for(col_name in colnames(url_agg_bound2[,-c("Gene","CladeOScope<br/>Score")])){
      # print(col_name)
      if(all(is.na(url_agg_bound2[[col_name]])))
        url_agg_bound2[[col_name]] <- as.integer(url_agg_bound2[[col_name]])
      url_agg_bound2[[col_name]]<-formatC(url_agg_bound2[[col_name]], width = 3,flag = 0)
    }
    
    for(col_name in colnames(url_agg_bound2[,-c("Gene","CladeOScope<br/>Score")])){
      url_agg_bound2[[col_name]]<-as.character(url_agg_bound2[[col_name]])
    }
    
    url_agg_bound2[url_agg_bound2=="-01"]<-"101"
    #write.csv(url_agg_bound2,"url_agg_bound_test.csv",row.names = F)
    
    # names(url_agg_bound2)[names(url_agg_bound2)=="Clades"]<-"No. of Different Clades"
    # names(url_agg_bound2)[names(url_agg_bound2)=="Eukaryota"]<-"Eukaryota Score"
    # names(url_agg_bound2)[names(url_agg_bound2)=="Primates"]<-"Primates Score"
    # names(url_agg_bound2)[names(url_agg_bound2)=="Mammalia"]<-"Mammalia Score"
    # names(url_agg_bound2)[names(url_agg_bound2)=="Chordata"]<-"Chordata Score"
    # names(url_agg_bound2)[names(url_agg_bound2)=="Fungi"]<-"Fungi Score"
    # names(url_agg_bound2)[names(url_agg_bound2)=="Viridiplantae"]<-"Viridiplantae Score"
    # names(url_agg_bound2)[names(url_agg_bound2)=="Alveolata"]<-"Alveolata Score"
    
    positions2<-bound_cld_rnk_tab$Gene[1:50]
    break_val2<-100
    
    gene_vec_list2<-list()
    for(clade in colnames(bound_cld_rnk_tab[,-c("Gene","CladeOScope<br/>Score")])){
      tmp<-bound_cld_rnk_tab[order(bound_cld_rnk_tab[[clade]],decreasing = F)]
      tmp<-tmp[tmp[[clade]]>0]
      gene_vec_list2[[clade]]<-tmp$Gene[1:100]
    }
    ord_agg_bound<-url_agg_bound2
    ord_agg_bound$Gene<-bound_cld_rnk_tab$Gene
    
    
    
    ## for rotated colnames
    #colnames(url_agg_bound2)<- sprintf('<div style="transform:rotate(-90deg);margin-top:30px;height:80px;width:60px;">%s</div>', colnames(url_agg_bound2))
    brks <- quantile(100:1, probs = seq(.05, .95, .05), na.rm = TRUE)
    op_brks <- sort(brks,decreasing = T)
    op_names<-names(op_brks)
    names(brks)<-op_names
    clrs <- round(seq(255, 105, length.out = length(brks) + 1), 0) %>% {paste0("rgb(", ., ",255,", ., ")")}
    clrs<-clrs[length(clrs):1]
    ################################################################
    #write.csv(query_single_gene,"cld_rnk_anlz_query_single_gene.csv",row.names = F)
    #return(list(url_agg_bound,1,gene_vec_list,clade_rank_plot_top_N,ord_agg_bound,query_single_gene))
    isolate(list(url_agg_bound2,1,gene_vec_list2,1,ord_agg_bound,
                 query_single_gene,bound_cld_rnk_tab,brks,clrs))
    #}
  })
  
  ########################################################################        
  ################## rendering the plots and text for qn #################
  
  # output$default_user_genes_qq<-renderText({
  #   input$btn_submit_qq
  #   isolate(user_query()[[4]])
  # })
  # 
  output$genes_network<-renderVisNetwork({
    input$btn_submit_qq
    isolate(genes_network_content())
  })
  
  genes_network_content<-reactive({
    # cat(file=stderr(),"input$btn_submit_qq:", input$btn_submit_qq, "\n")
    
    if(input$btn_submit_qq>0){
      query_genes <- user_query()[[4]]
      
      # cat(file=stderr(),"query_genes:", query_genes, "\n")
      # set network height upon query size: NOT WORKING :(
      if(length(query_genes) <= 5)
        network_h <- "300px"
      if(length(query_genes) > 5 & length(query_genes) < 20)
        network_h <- "400px"
      else if (length(query_genes) >=20 & length(query_genes) < 30)
        network_h <- "500px"
      else if (length(query_genes) >=30 & length(query_genes) < 40)
        network_h <- "600px"
      else
        network_h <- "700px"
      # print(network_h)
      
      all_clades_edges <- rbindlist(compact(user_NPP_cor_all_clades()))
      
      all_clades_edges$color <- colors_for_analyses[all_clades_edges$Clade]
      
      return(visNetwork(data.table(id=query_genes, label=query_genes), all_clades_edges,
                        width = "100%", height = network_h) %>%
               visOptions(highlightNearest = TRUE) %>%
               visNodes(shadow = T, size = 50,
                        shape = "image", image = "node.png",
                        font = list(align="left", vadjust = -110, size = 20)) %>%
               visEdges(font = list(size=5),
                        chosen = list(label = htmlwidgets::JS("function (values, id, selected, hovering) {
                                                  values.size = 14;
                                                }"))) %>%
               visPhysics(solver = "repulsion",
                          repulsion = list(centralGravity = 0.001,
                                           springLength = 400,
                                           springConstant = 0.001,
                                           nodeDistance = 50,
                                           damping = 0.9),
                          stabilization = list(enabled = TRUE, iterations = 1000)) #%>%
             # visInteraction(tooltipStyle = 'position: fixed;visibility:hidden;padding: 5px;white-space: nowrap;'))
             # visInteraction(hover = T) %>%
             # TBD: right now the font=0 makes the edge to disappear
             # visEvents(selectEdge = "function(e){
             #            alert('In selectEdge');
             #            alert(e.edges);
             #            this.body.data.edges.update({id: e.edges, fontSize: 14});
             #           }") %>%
             # visEvents(deselectEdge = "function(e){
             #            alert('In deselectEdge');
             #            alert(e.edges);
             #            this.body.data.edges.update({id: e.edges, fontSize: 0});
             #           }")
             # NOT working..:
             #              visEvents(selectEdge  = "function(e){
             #           var label_info = this.body.data.edges.get({
             #           fields: ['label', 'label_long'],
             #           filter: function (item) {
             #           return item.id === e.edges
             #           },
             #           returnType :'Array'
             #           });
             #           alert('In selectEdge');
             #           alert(e.edges);
             #           alert(label_info);
             #           this.body.data.edges.update({id: e.edges, label : label_info[0].label_long, label_long : label_info[0].label});
             #           }") %>% 
             #              visEvents(deselectEdge  = "function(e){
             #           var label_info = this.body.data.edges.get({
             #           fields: ['label', 'label_long'],
             #           filter: function (item) {
             #           return item.id === e.edges
             #           },
             #           returnType :'Array'
             #           });
             #           alert('In deselectEdge');
             #           alert(e.edges)
             #           alert(label_info)
             #           this.body.data.edges.update({id: e.edges, label : label_info[0].label_long, label_long : label_info[0].label});
             # }")
      )
    } # if(input$btn_submit_qq>0)
  })
  
  output$user_query_headline_qq<-renderText({
    input$btn_submit_qq
    qq_headline<-paste0("User Query (",length(user_query()[[4]])," Genes):")
    isolate(qq_headline)
  })
  
  # output$default_analyzed_query_qq<-renderText({
  #   input$btn_submit_qq
  #   isolate(user_query()[[2]])
  # })
  # 
  output$default_cor_map_qq<-renderIheatmap2({
    input$btn_submit_qq
    input$default_clade_qq
    input$default_cormap_user_title_qq
    # TBD: deal with NULL corr heatmap
    corr_hm <- isolate(correlation_heatmap())
    if(is.null(corr_hm))
      return(NULL)
    return(corr_hm)
    
  })
  
  output$default_bar_map_qq<-renderIheatmap2({
    input$btn_submit_qq
    input$default_clade_qq
    input$default_barmap_user_title_qq
    isolate(barcode_heatmap())
    # isolate(barcode_heatmap())
    
  })
  
  plot_width_test<-reactive({
    input$plot_width
  })
  
  output$test_modal_plot<-renderPlot({
    draw(barcode_heatmap())
  },width=function(){input$plot_width_bar},height=function(){input$plot_height_bar})
  
  
  # output$deb_tab_filt_user_query_qq<-DT::renderDataTable({
  #   input$btn_submit_qq
  #   
  #   isolate(DT::datatable(user_query()[[3]],
  #                         options=list(pageLength=5)#,rownames = F
  #                         #options=list(scrollX=F,sScrollY="75px",scrollCollapse=T)#,
  #                         #extentions=list("Scroller")
  #   ))
  # })
  
  output$default_rnd_sig<-renderPlot({
    input$btn_submit_qq
    input$rnd_plot_type
    input$col_font_size
    input$row_font_size
    isolate(rnd_sig())
  })
  
  ################## rendering the plots and text for qn #################
  
  output$default_user_genes_qn<-renderText({
    input$btn_submit_qn
    comma_vec<-gsub(';|,|_|"|%|$|#|*|@'," ", input$user_genes_qn)
    comma_vec<-unlist(comma_vec)
    validation_gene_vector<-unlist(strsplit(comma_vec,split=" ",fixed=F))
    validation_gene_vector<-toupper(validation_gene_vector)
    isolate(
      return(validation_gene_vector)
    )
  })
  
  output$default_analyzed_query_qn<-renderText({
    input$btn_submit_qn
    isolate(user_query()[[2]])
  })
  
  output$default_cor_map_qn<-renderIheatmap2({
    input$btn_submit_qn
    input$default_clade_qn
    input$n_most_qn
    #input$btn_submit_qn
    input$default_cormap_user_title_qn
    isolate(correlation_heatmap())
    
  })
  
  output$default_bar_map_qn<-renderIheatmap2({
    input$btn_submit_qn
    input$n_most_qn
    input$default_clade_qn
    input$default_barmap_user_title_qn
    isolate(barcode_heatmap())
    
  })
  
  output$deb_tab_filt_user_query_qn<-DT::renderDataTable({
    #input$btn_submit_qn
    input$default_clade_qn
    # print("IN renderDataTable FOR deb_tab_filt_user_query_qn ")
    isolate(DT::datatable(user_query()[[3]],
                          options=list(pageLength=5),rownames = F
                          #options=list(scrollX=F,sScrollY="75px",scrollCollapse=T)#,
                          #extentions=list("Scroller")
    ))
  })
  
  output$clade_rank_table_qn<-DT::renderDataTable({
    formatSuppressedValues <- JS("
                             function(data, type) {
                                             if (type !== 'display') return data;
                                             if (data !== '101') return data;
                                             return '-';
                                                }
                                             ")
    
    
    input$btn_submit_qn
    isolate(
      cld_rnk_tab<-DT::datatable(clade_rank_anlz()[[1]],rownames = F,escape = F, 
                                 options = list(pageLength=25, 
                                                scrollX = F, autoWidth = F, # to avoid too-wide columns and scrolling
                                                search = list(regex = TRUE) ,
                                                # headerCallback = JS(tableHeaderCallback),
                                                initComplete = JS(# JS to modify the table headers
                                                  "function(settings, json) {",
                                                  "$('#clade_rank_table_qn thead tr th').css({ 'writing-mode':'vertical-rl', 'transform': 'rotate(180deg)', 'vertical-align':'top'})",
                                                  "}"),
                                                columnDefs = list(
                                                  list(
                                                    targets = '_all',
                                                    render = formatSuppressedValues),
                                                  list(className = 'dt-center', targets = 1:(length(relevant_clades)+1))
                                                )
                                 )) %>%
        formatStyle('CladeOScope<br/>Score', backgroundColor = '#6ce0ef', fontWeight = 'bold') %>%
        formatStyle(colnames(clade_rank_anlz()[[1]])[-2], backgroundColor = styleInterval(clade_rank_anlz()[[8]], clade_rank_anlz()[[9]]))
      
      #cld_rnk_tab
    )
    
  })
  
  most_cor_vector_qn<-reactive({
    
    input$default_clade_qn
    input$n_most_qn
    vec_by_clade<-clade_rank_anlz()[[3]]
    vec_by_clade<-vec_by_clade[[default_clade()]]
    sub_vec_by_clade<-vec_by_clade[1:input$n_most_qn]
    isolate(sub_vec_by_clade)
    #return(vec_by_clade)
  })
  
  output$most_cor_vector_qn_text<-renderText({
    input$default_clade_qn
    input$btn_submit_qn
    input$n_most_qn
    vec_by_clade<-clade_rank_anlz()[[3]]
    vec_by_clade<-vec_by_clade[[default_clade()]]
    #vec_by_clade<-vec_by_clade[length(vec_by_clade):1]
    #write.csv(vec_by_clade,"test_vec.csv")
    sub_vec_by_clade<-vec_by_clade[1:input$n_most_qn]
    #write.csv(sub_vec_by_clade,"test_vec2.csv")
    
    isolate(sub_vec_by_clade)
    
    #vec_by_clade<-clade_rank_anlz()[[3]]
    #isolate(clade_rank_anlz()[[3]][[default_clade()]])
    
    #isolate(DT::datatable(clade_rank_anlz()[[1]],rownames = F))
  })
  
  output$after_paralog_filtration_head_qn<-renderText({
    input$btn_submit_qn
    input$default_clade_qn
    input$n_most_qn
    isolate(paste0("After Paralog Filtration (",length(user_query()[[2]])," Genes):"))
    #isolate(DT::datatable(clade_rank_anlz()[[1]],rownames = F))
  })
  
  output$most_cor_filt_qn<-renderText({
    input$default_clade_qn
    input$n_most_qn
    isolate(user_query()[[2]])
    #isolate(DT::datatable(clade_rank_anlz()[[1]],rownames = F))
  })
  
  output$clade_rank_plot_qn<-renderPlot({
    input$btn_submit_qn
    isolate(clade_rank_anlz()[[4]])
  })
  
  # observeEvent(input$enrichr_button_qq, {
  #   genes=isolate(user_query()[[4]])
  #   
  #   genes_str = paste0(genes, collapse = "\n")
  #   print(genes_str)
  #   description_str = paste0("User ", length(genes), " Genes list")
  #   r <- POST(ENRICHR_ADDLIST_URL,
  #             body = list("list" = genes_str, "description" = description_str)
  #   )
  # })
  # ########################################################################
  ############### download the heatmaps & table for multiple genes #######
  # output$download_cormap_qq<-downloadHandler(
  #         filename ="cor_heat_map.png",
  #         content = function(file){
  #                 cormap<-correlation_heatmap() 
  #                 cormap <-cormap %>% add_col_title(input$plot_title,side="top")
  #                 save_iheatmap(cormap,file,vwidth=as.integer(input$plot_width),vheight=as.integer(input$plot_height))
  #         },
  #         contentType = "image/png"
  # )
  
  output$download_cormap_qq_png<-downloadHandler(
    filename ="cor_heat_map.png",
    content = function(file){
      png(file,width=as.integer(input$png_plot_width),height=as.integer(input$png_plot_height))
      draw(correlation_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/png"
  )
  
  output$download_cormap_qq_pdf<-downloadHandler(
    filename ="cor_heat_map.pdf",
    content = function(file){
      pdf(file,width=as.integer(input$pdf_plot_width),height=as.integer(input$pdf_plot_height))
      draw(correlation_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/pdf"
  )
  
  output$download_barmap_qq_png<-downloadHandler(
    filename ="bar_heat_map.png",
    content = function(file){
      png(file,width=as.integer(input$png_plot_width),height=as.integer(input$png_plot_height))
      draw(barcode_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/png"
  )
  
  output$download_barmap_qq_pdf<-downloadHandler(
    filename ="bar_heat_map.pdf",
    content = function(file){
      pdf(file,width=as.integer(input$pdf_plot_width),height=as.integer(input$pdf_plot_height))
      draw(barcode_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/pdf"
  )
  
  # output$download_barmap_qq<-downloadHandler(
  #         filename ="bar_heat_map.png",
  #         content = function(file){
  #                 barmap<-barcode_heatmap() 
  #                 barmap <-barmap %>% add_col_title(input$plot_title,side="top")
  #                 save_iheatmap(barmap,file,vwidth=as.integer(input$plot_width),vheight=as.integer(input$plot_height))
  #                 
  #         },
  #         contentType = "image/png"
  # )
  
  output$download_rnd_sig_png<-downloadHandler(
    filename ="Random_significance_plot.png",
    content = function(file){
      png(file,width=as.integer(input$png_plot_width),height=as.integer(input$png_plot_height))
      plot(rnd_sig())
      dev.off() 
    },
    contentType = "image/png"
  )
  output$download_rnd_sig_pdf<-downloadHandler(
    filename ="Random_significance_plot.pdf",
    content = function(file){
      pdf(file,width=as.integer(input$pdf_plot_width),height=as.integer(input$pdf_plot_height))
      plot(rnd_sig())
      dev.off() 
    },
    contentType = "image/pdf"
  )
  
  output$download_result_tab_qq<-downloadHandler(
    filename ="gene_results_table.csv",
    content = function(fname){
      write.csv(user_query()[3],fname,row.names = F)
      
    },
    contentType = "text/csv"
  )
  
  # output$download_filt_qq<-downloadHandler(
  #   filename ="gene_results_list.csv",
  #   content = function(fname){
  #     write.csv(user_query()[[2]],fname,row.names = F)
  #   },
  #   contentType = "text/csv"
  # )
  
  
  
  ############# download the heatmaps & table for 1 gene #########################
  
  # output$download_cormap_qn<-downloadHandler(
  #         filename ="cor_heat_map.png",
  #         content = function(file){
  #                 cormap<-correlation_heatmap() 
  #                 cormap <-cormap %>% add_col_title(input$plot_title,side="top")
  #                 save_iheatmap(cormap,file,vwidth=as.integer(input$plot_width),vheight=as.integer(input$plot_height))
  #         },
  #         contentType = "image/png"
  # )
  output$download_cormap_qn_png<-downloadHandler(
    filename ="cor_heat_map.png",
    content = function(file){
      png(file,width=as.integer(input$png_plot_width),height=as.integer(input$png_plot_height))
      draw(correlation_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/png"
  )
  
  output$download_cormap_qn_pdf<-downloadHandler(
    filename ="cor_heat_map.pdf",
    content = function(file){
      pdf(file,width=as.integer(input$pdf_plot_width),height=as.integer(input$pdf_plot_height))
      draw(correlation_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/pdf"
  )
  
  output$download_barmap_qn_png<-downloadHandler(
    filename ="bar_heat_map.png",
    content = function(file){
      png(file,width=as.integer(input$png_plot_width),height=as.integer(input$png_plot_height))
      draw(barcode_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/png"
  )
  
  output$download_barmap_qn_pdf<-downloadHandler(
    filename ="bar_heat_map.pdf",
    content = function(file){
      pdf(file,width=as.integer(input$pdf_plot_width),height=as.integer(input$pdf_plot_height))
      draw(barcode_heatmap_for_download())
      dev.off() 
    },
    contentType = "image/pdf"
  )
  
  # output$download_barmap_qn<-downloadHandler(
  #         filename ="bar_heat_map.png",
  #         content = function(file){
  #                 barmap<-barcode_heatmap() 
  #                 barmap <-barmap %>% add_col_title(input$plot_title,side="top")
  #                 save_iheatmap(barmap,file,vwidth=as.integer(input$plot_width),vheight=as.integer(input$plot_height))
  #         },
  #         contentType = "image/png"
  # )
  
  output$download_clade_rank_plot_qn_png<-downloadHandler(
    filename ="Clade_rank_plot.png",
    content = function(file){
      png(file,width=as.integer(input$png_plot_width),height=as.integer(input$png_plot_height))
      draw(rank_plot_heatmap_qn())
      dev.off() 
    },
    contentType = "image/png"
  )
  
  output$download_clade_rank_plot_qn_pdf<-downloadHandler(
    filename ="Clade_rank_plot.pdf",
    content = function(file){
      pdf(file,width=as.integer(input$pdf_plot_width),height=as.integer(input$pdf_plot_height))
      draw(rank_plot_heatmap_qn())
      dev.off() 
    },
    contentType = "image/pdf"
  )
  
  output$download_result_tab_qn<-downloadHandler(
    filename ="gene_results_table.csv",
    content = function(fname){
      write.csv(user_query()[3],fname,row.names = F)
      
    },
    contentType = "text/csv"
  )
  
  output$download_species_scores<-downloadHandler(
    
    # TBD: remove
    # print("input lpp_or_npp")
    # print(input$lpp_or_npp)
    filename =("Query_normalized_phylogenetic_profile.csv"),
    content = function(fname){
      
      # spec_mat<-(NPP_mat[sub_vec_query,clades_json[[default_clade()]][[2]]])
      # reorder the genes by olo_clust() -> same order as the heatmap
      rows_hclust <- olo_clust()
      
      # The matrix from user_NPP_cor()[[1]] or user_NPP_cor()[[3]] is already reduced to the default_clade() species only,
      # no need to add "(clades_json[[default_clade()]]$inds+1)"
      if(input$lpp_or_npp=="NPP")
        spec_mat <- user_NPP_cor()[[1]][rows_hclust$labels[rev(rows_hclust$order)], ] #(clades_json[[default_clade()]]$inds+1)] #[[2]]]
      else #
        spec_mat <- user_NPP_cor()[[3]][rows_hclust$labels[rev(rows_hclust$order)], ]# (clades_json[[default_clade()]]$inds+1)] #[[2]]]
      
      colnames(spec_mat) <- mapvalues(colnames(spec_mat),
                                      from = as.character(species_dict$taxid),
                                      to = species_dict$scientific_name,
                                      warn_missing = F)
      # rownames(spec_mat)<-sub_vec_query
      write.csv(spec_mat,fname,row.names = T)
    },
    contentType = "text/csv"
  )
  
  # output$download_species_scores_qn<-downloadHandler(
  #   
  #   filename =("Query_normalized_phylogenetic_profile.csv"),
  #   content = function(fname){
  #     #input$default_clade_qn
  #     #input$btn_submit_qn
  #     #input$n_most_qn
  #     # comma_vec<-gsub(';|,|_|"|%|$|#|*|@'," ", input$user_genes_qn)
  #     # comma_vec<-unlist(comma_vec)
  #     # validation_gene_vector<-unlist(strsplit(comma_vec,split=" ",fixed=F))
  #     # validation_gene_vector<-toupper(validation_gene_vector)
  #     # validation_gene_vector<-validation_gene_vector[validation_gene_vector>0]
  #     # validation_gene_vector<-unique(validation_gene_vector)
  #     # 
  #     # vec_by_clade<-clade_rank_anlz()[[3]]
  #     # vec_by_clade<-vec_by_clade[[default_clade()]]
  #     # sub_vec_by_clade<-vec_by_clade[1:input$n_most_qn]
  #     # sub_vec_query<-c(sub_vec_by_clade,validation_gene_vector)
  #     # spec_mat<-(NPP_mat[sub_vec_query,clades_json[[default_clade()]][[2]]])
  #     rows_hclust <- olo_clust()
  #     spec_mat <- user_NPP_cor()[[1]][rows_hclust$labels[rev(rows_hclust$order)],clades_json[[default_clade()]][[2]]]
  #     
  #     colnames(spec_mat) <- mapvalues(colnames(spec_mat),
  #                                     from = as.character(species_dict$taxid),
  #                                     to = species_dict$scientific_name,
  #                                     warn_missing = F)
  #     # rownames(spec_mat)<-sub_vec_query
  #     
  #     # col_vec<-colnames(spec_mat)
  #     # gene_vec<-col_vec
  #     # gene_vec[-1]<-""
  #     # 
  #     # gene_vec[1]<-paste0(validation_gene_vector," NPP (Normalized phylogenetic profile)")
  #     # print(gene_vec[1])
  #     # spec_mat<-rbind(spec_mat,gene_vec)
  #     # #spec_mat<-rbind(col_vec,spec_mat)
  #     write.csv(spec_mat,fname,row.names = T)
  #   },
  #   contentType = "text/csv"
  # )
  
  output$download_clade_rank_tab_qn<-downloadHandler(
    filename ="Clade_rank_table.csv",
    content = function(fname){
      write.csv((clade_rank_anlz()[[5]]),fname,row.names = F)
      
    },
    contentType = "text/csv"
  )
  
  output$download_filt_qn<-downloadHandler(
    filename ="gene_results_list.csv",
    content = function(fname){
      write.csv(user_query()[[2]],fname,row.names = F)
    },
    contentType = "text/csv"
  )
  
  output$download_full_qn<-downloadHandler(
    #input$default_clade_qn,
    filename ="gene_results_list.csv",
    content = function(fname){
      #vec_by_clade<-clade_rank_anlz()[[3]]
      #results<-vec_by_clade[[default_clade()]]
      results<-most_cor_vector_qn()
      write.csv(results,fname,row.names = F)
    },
    contentType = "text/csv"
  )
  
  output$download_network_edges<-downloadHandler(
    filename = "network_edges.csv",
    content = function(fname){
      all_clades_edges <- rbindlist(compact(user_NPP_cor_all_clades()))
      if(nrow(all_clades_edges) > 0) {
        write.csv(all_clades_edges[, .(from, to, Clade)], fname, row.names = F)
      } else {
        # If no edges, create empty file with headers
        write.csv(data.table(from=character(), to=character(), Clade=character()), 
                  fname, row.names = F)
      }
    },
    contentType = "text/csv"
  )
  
  compare_user_text_qq<-reactive({
    input$btn_submit_qq
    isolate(input$user_genes_qq)
  })
  
  compare_user_text_qn<-reactive({
    input$btn_submit_qn
    isolate(input$user_genes_qn)
    
  })
  
  # compare_user_N_qn<-reactive({
  #         input$btn_submit_qn
  #         isolate(input$n_most_qn)
  #         
  # })
  
  ########### automatically upload the modal window - landing page #######
  #toggleModal(session, "landing_page", toggle = "open")
  
  ########################################################################
  
  ### this is the problematic code!! that crushes!!!! 
  
  observe({ 
    input$btn_submit_qq
    isolate(
      if(is.null(input$default_clade_qq)){
        return()
      }else
        
        if(input$default_clade_qq!="Eukaryota"){
          
          x<-"Eukaryota"
          # Can also set the label and select items
          updateRadioButtons(session, "default_clade_qq",
                             
                             selected = x
          )
        } #else if (input$default_clade_qq=="Eukaryota"){
      #   x<-"Primates"
      #   updateRadioButtons(session, "default_clade_qq",
      #                      selected = x
      #   )
      #   print(x)
      #   
      #   x<-"Eukaryota"
      #   updateRadioButtons(session, "default_clade_qq",
      #                      selected = x
      #   )
      #   print(x)
      # }
    )
  })
  
  observe({ 
    input$btn_submit_qn
    isolate(
      if(is.null(input$default_clade_qn)){
        return()
      }else
        
        if(input$default_clade_qn!="Eukaryota"){
          query <- parseQueryString(session$clientData$url_search)
          clade <- query[["clade"]]
          # Remove the "clade=XX" from querystring - otherwise it sets the default clade for all following analyses.
          if(!is.null(clade)) {
            hash <- getUrlHash()
            updated_query <- paste0("?", hash)
            updateQueryString(updated_query, mode = "push")
          }
          
          # Reset back to Eukaryota, but only if clade is not set by URL parameter
          if(is.null(clade) || (!clade %in% relevant_clades)) {
            x<-"Eukaryota"
            # Can also set the label and select items
            updateRadioButtons(session, "default_clade_qn",
                               
                               selected = x
            )
          }
        } # else if (input$default_clade_qn=="Eukaryota"){
      #   x<-"Primates"
      #   updateRadioButtons(session, "default_clade_qn",
      #                      selected = x
      #   )
      #   print(x)
      #   
      #   x<-"Eukaryota"
      #   updateRadioButtons(session, "default_clade_qn",
      #                      selected = x
      #   )
      #   print(x)
      # }
    )
  })
  
  ######################### controllers for the BSMODAL windows ##################
  ################ download heatmap windows ##############################
  png_optimal_size_text <- reactive({
    paste0("PNG: optimal size is 2000X", input$png_plot_height, " px")
  })
  
  output$png_optimal_size_text <- renderText({
    png_optimal_size_text()
  })
  
  pdf_optimal_size_text <- reactive({
    paste0("PDF: optimal size is 20X", input$pdf_plot_height, " inches")
  })
  
  output$pdf_optimal_size_text <- renderText({
    pdf_optimal_size_text()
  })
  
  observeEvent(input$pop_barmap_qq, {
    toggleModal(session, 'resolution', toggle = "open")
  }, ignoreInit = T)
  
  observeEvent(input$pop_cormap_qq, {
    toggleModal(session, 'resolution', toggle = "open")
  }, ignoreInit = T)
  
  observeEvent(input$pop_cormap_qn, {
    toggleModal(session, 'resolution', toggle = "open")
  }, ignoreInit = T)
  
  observeEvent(input$pop_barmap_qn, {
    toggleModal(session, 'resolution', toggle = "open")
  }, ignoreInit = T)
  
  observeEvent(input$pop_clade_rank, {
    toggleModal(session, 'resolution', toggle = "open")
  }, ignoreInit = T)
  
  observeEvent(input$pop_rnd_sig_download, {
    toggleModal(session, 'resolution', toggle = "open")
  }, ignoreInit = T)
  
  
  observeEvent(input$pop_cormap_qq, {
    shinyjs::show("download_cormap_qq_png")
    shinyjs::show("download_cormap_qq_pdf")
    hide("download_barmap_qq_png")
    hide("download_cormap_qn_png")
    hide("download_barmap_qn_png")
    hide("download_profiles_div")
    hide("download_species_scores")
    hide("download_clade_rank_plot_qn_png")
    hide("download_rnd_sig_png")
    
    hide("download_barmap_qq_pdf")
    hide("download_cormap_qn_pdf")
    hide("download_barmap_qn_pdf")
    hide("download_clade_rank_plot_qn_pdf")
    hide("download_rnd_sig_pdf")
    
    
  })
  
  observeEvent(input$pop_barmap_qq, {
    hide("download_cormap_qq_png")
    hide("download_cormap_qq_pdf")
    shinyjs::show("download_barmap_qq_png")
    hide("download_cormap_qn_png")
    hide("download_barmap_qn_png")
    hide("download_clade_rank_plot_qn_png")
    hide("download_rnd_sig_png")
    
    shinyjs::show("download_barmap_qq_pdf")
    hide("download_cormap_qn_pdf")
    hide("download_barmap_qn_pdf")
    shinyjs::show("download_profiles_div")
    shinyjs::show("download_species_scores")
    hide("download_clade_rank_plot_qn_pdf")
    hide("download_rnd_sig_pdf")
    
    
  })
  
  observeEvent(input$pop_cormap_qn, {
    
    hide("download_cormap_qq_png")
    hide("download_cormap_qq_pdf")
    hide("download_barmap_qq_png")
    shinyjs::show("download_cormap_qn_png")
    hide("download_barmap_qn_png")
    hide("download_profiles_div")
    hide("download_species_scores")
    hide("download_clade_rank_plot_qn_png")
    hide("download_rnd_sig_png")
    
    hide("download_barmap_qq_pdf")
    shinyjs::show("download_cormap_qn_pdf")
    hide("download_barmap_qn_pdf")
    hide("download_clade_rank_plot_qn_pdf")
    hide("download_rnd_sig_pdf")
    
    
  })
  
  observeEvent(input$pop_barmap_qn, {
    hide("download_cormap_qq_png")
    hide("download_cormap_qq_pdf")
    hide("download_barmap_qq_png")
    hide("download_cormap_qn_png")
    shinyjs::show("download_barmap_qn_png")
    shinyjs::show("download_profiles_div")
    shinyjs::show("download_species_scores")
    hide("download_clade_rank_plot_qn_png")
    hide("download_rnd_sig_png")
    
    hide("download_barmap_qq_pdf")
    hide("download_cormap_qn_pdf")
    shinyjs::show("download_barmap_qn_pdf")
    hide("download_clade_rank_plot_qn_pdf")
    hide("download_rnd_sig_pdf")
    
    
  })
  
  observeEvent(input$pop_clade_rank, {
    hide("download_cormap_qq_png")
    hide("download_cormap_qq_pdf")
    hide("download_barmap_qq_png")
    hide("download_cormap_qn_png")
    hide("download_barmap_qn_png")
    hide("download_profiles_div")
    hide("download_species_scores")
    shinyjs::show("download_clade_rank_plot_qn_png")
    hide("download_rnd_sig_png")
    
    hide("download_barmap_qq_pdf")
    hide("download_cormap_qn_pdf")
    hide("download_barmap_qn_pdf")
    shinyjs::show("download_clade_rank_plot_qn_pdf")
    hide("download_rnd_sig_pdf")
    
    
    
  })
  
  observeEvent(input$pop_rnd_sig_download, {
    hide("download_cormap_qq_png")
    hide("download_cormap_qq_pdf")
    hide("download_barmap_qq_png")
    hide("download_cormap_qn_png")
    hide("download_barmap_qn_png")
    hide("download_profiles_div")
    hide("download_species_scores")
    hide("download_clade_rank_plot_qn_png")
    shinyjs::show("download_rnd_sig_png")
    
    hide("download_barmap_qq_pdf")
    hide("download_cormap_qn_pdf")
    hide("download_barmap_qn_pdf")
    hide("download_clade_rank_plot_qn_pdf")
    shinyjs::show("download_rnd_sig_pdf")
    
    
    
  })
  ############# open and download paralog filtered results modal##########
  observeEvent(input$pop_result_tab_qn, {
    toggleModal(session, 'full_paralog_tab', toggle = "open")
  }, ignoreInit = T)
  
  
  # observeEvent(input$pop_result_tab_qq, {
  #   shinyjs::show("download_result_tab_qq")
  #   show("deb_tab_filt_user_query_qq")
  #   hide("download_result_tab_qn")
  #   hide("deb_tab_filt_user_query_qn")
  #   
  # })
  
  observeEvent(input$pop_result_tab_qn, {
    shinyjs::show("download_result_tab_qn")
    show("deb_tab_filt_user_query_qn")
    hide("download_result_tab_qq")
    # hide("deb_tab_filt_user_query_qq")
    
  })
  
  
  ########################################################################
  ######### pop modal window for paralog filtration attention ############
  observeEvent(input$btn_submit_qq,{
    input$btn_submit_qq
    if(user_query()[[5]]==1){
      # print("No paralog in the query. no need to pop up")
    }else if (user_query()[[5]]==0){
      shinyjs::click("pop_paralog_attention_modal_qq")
      # print("Query contatins paralogs. pop up for attention")
    }
    
  })
  
  observeEvent(input$btn_submit_qn,{
    if(input$pop_paralog_attention_modal_qn!=1){
      if(user_query()[[5]]==1){
        # print("No paralog in the query. no need to pop up") ## should there be such case?
      }else if (user_query()[[5]]==0){
        shinyjs::click("pop_paralog_attention_modal_qn")
        # print("Query contatins paralogs. pop up for attention")
      }
    }
  })
  
  observeEvent(input$skip_to_analyze, {
    updateTabsetPanel(session, "base_nav",
                      selected = "Analyze")
  })
  
  # Toggle statistics section visibility
  observeEvent(input$show_statistics_btn, {
    toggle("statistics_section")
  })
  
  # Render statistics table
  output$rnd_sig_stats_table <- DT::renderDataTable({
    stats_data <- rnd_sig_statistics()
    if(is.null(stats_data)) return(NULL)
    
    # Format the table for display with proper handling of very small values
    display_data <- stats_data[, .(
      Clade = Clade,
      `Query Score` = round(query_score, 4),
      `P-Value` = ifelse(p_value < 0.0001, "< 0.0001", sprintf("%.4f", p_value)),
      `FDR` = ifelse(fdr < 0.0001, "< 0.0001", sprintf("%.4f", fdr)),
      `# Genes` = num_genes,
      Significance = significant
    )]
    
    DT::datatable(display_data,
                  rownames = FALSE,
                  options = list(
                    pageLength = 20,
                    scrollX = TRUE,
                    dom = 't'
                  )) %>%
      formatStyle('FDR',
                  backgroundColor = styleInterval(c(0.01, 0.05), 
                                                  c('#90EE90', '#FFFFE0', 'white')))
  })
  
  # Download handler for statistics table
  output$download_rnd_stats <- downloadHandler(
    filename = "random_significance_statistics.csv",
    content = function(fname) {
      stats_data <- rnd_sig_statistics()
      if(!is.null(stats_data)) {
        write.csv(stats_data[, .(Clade, query_score, p_value, fdr, num_genes)], 
                  fname, row.names = FALSE)
      }
    },
    contentType = "text/csv"
  )
  
  # output$rnk_heatmap_qn<-renderPlot({
  #   # print("In rnk_heatmap_qn")
  #   draw(rank_plot_heatmap_qn(),
  #        merge_legend = TRUE,
  #        heatmap_legend_side = "bottom", 
  #        annotation_legend_side = "bottom")
  # })
  # observeEvent(
  #         length(input$user_genes_qq)!=0, {
  #         shinyjs::hide("text_restrict_qq")
  #         #hide("valid_input_qq_green")
  #         #print("0_qq")
  #         })
  # 
  ################################################################################        
})
#print(sort( sapply(ls(),function(x){object.size(get(x))})))
shinyApp(ui2,server)
#runApp(list(ui = ui, server = server))
