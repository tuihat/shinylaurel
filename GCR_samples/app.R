#GCR Sample Remaining Application
#started: 23 January 2024
#updated: 4 December 2026
#Laurel Childress; childress@tamu.edu

###############################################################################
# This application provides tools to determine how much sample remains in cores
#...where the sample record is maintained in JANUS/LIMS.
###############################################################################

#######################--PACKAGES--#############################################
if(!require(shiny)){
    install.packages("shiny")
    library(shiny) #shiny
}

if(!require(shinyjs)){
    install.packages("shinyjs")
    library(shinyjs) #shinyjs
}

if(!require(dplyr)){
  install.packages("dplyr")
  library(dplyr) #pipes
}

if(!require(DT)){ #check if the package is installed and sourced
  install.packages("DT") #if not, install the package
  library(DT) #and source the package
}

if(!require(ggplot2)){
  install.packages("ggplot2")
  library(ggplot2) #graphs
}

if(!require(data.table)){
  install.packages("data.table")
  library(data.table) #fread
}

if(!require(shinycssloaders)){
  install.packages("shinycssloaders")
  library(shinycssloaders) #ocupado; come back later
}

################################################################################

####################--IMPORT DATA--#############################################
import_samples1 <- fread("JANUSLIMS_samples_part_1.csv", stringsAsFactors = FALSE)
import_samples2 <- fread("JANUSLIMS_samples_part_2.csv", stringsAsFactors = FALSE)
import_samples3 <- fread("JANUSLIMS_samples_part_3.csv", stringsAsFactors = FALSE)

import_samples <- rbind(import_samples1, import_samples2, import_samples3)
################################################################################

#############--ORDER SETTING FOR EXPEDITIONS, REPOS, LITHO######################
all_exp <- c("1","2","3","4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "314", "315", "316", "319", "320T", "320", "321", "322", "313", "323", "324", "317", "318", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "339", "340T", "340", "342", "337", "344", "345", "338", "341S", "341", "343", "343T", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356",  "357", "359", "360", "361", "365", "362T", "364", "362", "370", "363", "366", "367", "368", "371", "369", "372", "381", "374", "375", "376", "358", "368X", "379", "382", "383",  "379T", "385", "378", "384", "386", "390C", "395E", "395C", "396", "391","392", "390", "393", "397T", "397", "398", "399", "395", "400", "401", "402", "403")
###############################################################################

####################--USER INTERFACE--##########################################
ui <- fluidPage(useShinyjs(), #to use shinyjs
                navbarPage("GCR Sample Planning Apps, Vol. 2", #title of the whole app
                           tabPanel("How much sample is remaining?", #App 1
                                    h4("Determine how much material remains in a core"),
                                    tags$i("Important note: this app will only work for cores with all 
                                           samples registered in Janus/LIMS.",
                                           style = "color: red;"), br(),
                                    tags$i("Samples from the BCR may be accessed at",
                                           a("https://mdis2.marum.de", 
                                             href = "https://mdis2.marum.de"),
                                           style = "color: red;"), br(),
                                    tags$i("LIMS sample lists last 
                                           updated early December 2026.",
                                           style = "color: red;"), br(),
                                    tags$i("Please note that there are very few guardrails
                                          in this application. If changing values causes
                                          disruptions, refresh the app.",
                                           style = "color: red;"), br(),
                                    fluidRow(
                                      column(4, #user supplies Exp Site Hole
                                             h4("Expedition-Site-Hole"),
                                             selectInput('var11', 'Select Expedition', 
                                                         choices = c("choose Expedition first" = "", all_exp)),
                                             selectInput('var22', 'Select Site', 'placeholder11'),
                                             selectInput('var33', 'Select Hole', 'placeholder22')),
                                      column(4, #user supplies interval top
                                             h4("Core"),
                                             selectInput('var44', 'Select Core', 
                                            choices = c("choose Expedition first" = "", unique(import_samples$Core)))),
                                      column(4, #user supplies interval settings
                                             h4("Section Half"),
                                             selectInput("selecthalf", "Choose A/W:", 
                                                         choices = c("A","W"), selected = "W"))),
                                    br(), 
                                    fluidRow(
                                      column(4),
                                      column(1,
                                             uiOutput("prevCore")),
                                      column(3,
                                        textOutput("sampleID"), #sample ID output
                                        tags$head(tags$style(HTML("#sampleID {font-size: 30px;text-align: center;}")))
                                      ),
                                    column(1,
                                           uiOutput("nextCore")),
                                    column(5)
                                    ),
                                    br(),
                                    withSpinner(plotOutput("coolplot"), image = "GCR_logo.gif",
                                                image.width = "100px",  # Optional: set width
                                                image.height = "100px"), #Optional: set height
                                    br(),
                                    h2("Table of samples:"),
                                    br(), br(),
                                    DT::dataTableOutput("results2"), #display the results
                                    width = 10,
                                    fluidRow( #downloadable results for user
                                      column(12, 
                                             downloadButton("downloadtable2", "Download results", style='padding:4px; font-size:80%'))),
                                    br(),br(),
                                    tags$i("These are not official GCR/IODP-JRSO applications 
                                    and functionality is not guaranteed. User assumes all risk."),
                                    br(),
                                    tags$i("Questions, comments, concerns, compliments: shinylaurelwebmaster@gmail.com"),
                                    br(),
                                    tags$i("This app can be cited by",
                                           a("https://doi.org/10.5281/zenodo.10498831", 
                                             href = "https://doi.org/10.5281/zenodo.10498831"))
                                    ))) #italic disclaimer
################################################################################

#####################--SERVER FUNCTIONS-########################################
server <- function(input, output, session) {
  
  ####################--IMPORT DATA SERVER SIDE--###############################
  import_DSDP <- read.csv("Section Summary_DSDP.csv", stringsAsFactors = FALSE)
  import_ODP <- read.csv("Section Summary_ODP.csv", stringsAsFactors = FALSE)
  import_IODP <- read.csv("Section Summary_IODP.csv", stringsAsFactors = FALSE)
  section_summary <- do.call("rbind", list(import_DSDP, import_ODP, import_IODP))
  section_summary <- subset(section_summary, Curated.length..m. > 0)
    
  #################--MANAGE USER INPUT--########################################
    toListen <- reactive({
      list(input$var11, input$var22, input$var33)
    })
    
    toListen2 <- reactive({
      list(input$var11, input$var22, input$var33, input$var44)
    })
    
    observeEvent(input$var11, { #use Exp to limit Site choices
      site <- unique(with(import_samples, Site[Exp == input$var11]))
      updateSelectizeInput(session, "var22", choices = site, server = TRUE)
    })
    
    observeEvent(input$var22, { #use Site to limit Hole choices
      hole <- unique(with(import_samples, Hole[Site == input$var22]))
      updateSelectizeInput(session, "var33", choices = hole, server = TRUE)
    })
    ## limit the core and section choices for the top
    observeEvent(toListen(), { #use Site and Hole to limit Core choices
      core <- unique(with(import_samples, Core[Site == input$var22 & Hole == input$var33]))
      updateSelectizeInput(session, "var44", choices = core, server = TRUE)
    })
    
  ##Filtering total sample list from user  
    filtered2 <- reactive({
      req(input$var11, input$var22, input$var33, input$var44)
      #Cut it all down to just the core of interest
      import_samples2 <- subset(import_samples, Exp == input$var11 & Site == input$var22 & Hole == input$var33 & Core == input$var44)
      #only keep half (and WRND) they want
      import_samples3 <- subset(import_samples2, A.W == input$selecthalf | A.W == "" | A.W == "WR")
      #split WRND row volume in half
      import_samples3$newVol <- ifelse(import_samples3$A.W == "" | import_samples3$A.W == "WR", import_samples3$Volume..cm3./2, import_samples3$Volume..cm3.)
      #######split up each sample by centimeter#################################
      #divy up the volume by the length of the sample
      import_samples3$newVol2 <- import_samples3$newVol/import_samples3$Length..cm.
      
      if(nrow(import_samples3)>0) {
      thelist <- list() #make an empty list
      for(i in 1:nrow(import_samples3)){ #step through user choice of core
        df_obj <- import_samples3[i,]
        sample_by_cm <- df_obj[rep(seq(nrow(df_obj)), df_obj$Length..cm.),] #make each cm of sample into a row
        if(nrow(sample_by_cm) > 1){
          sample_by_cm$top_cm <- (sample_by_cm$Top.offset..cm.[1]):(sample_by_cm$Top.offset..cm.[1] + (nrow(sample_by_cm)-1)) #add a column for the top cm
        } else {
          sample_by_cm$top_cm <- sample_by_cm$Top.offset..cm.
        }
        sample_by_cm$bottom_cm <- sample_by_cm$top_cm + 1 #add a column for the bottom cm measurement in section
        thelist[[i]] <- sample_by_cm #store the section-based dataframe to a list
      }
      #Smash all the section-based dataframes together
      import_samples4 <- do.call("rbind", thelist)
      #######trim it down#######################################################
      import_samples5 <- import_samples4[,c(1:6,15,16,14)]
      #######combine volumes for any overlaps#################################
      overlap_columns <- import_samples5[,c("Exp", "Site", "Hole", "Core", "Type", "Sect", "top_cm")]
      sample_overlap <- import_samples5[duplicated(overlap_columns) | duplicated(overlap_columns, fromLast=TRUE),]
      if(nrow(sample_overlap) > 0) {
          sample_overlap$ref <- paste0(sample_overlap$Sect,"-",sample_overlap$top_cm)
          
          overlap_list <- list()
          for(i in unique(sample_overlap$ref)) {
            df <- subset(sample_overlap, ref == i)
            df_new <- df[1,]
            df_new$newVol2 <- sum(df$newVol2)
            df_new <- df_new[,c(1:9)]
            overlap_list[[i]] <- df_new
          }
          #Smash all the section-based dataframes together
          overlap_df <- do.call("rbind", overlap_list)
      } else {
        overlap_df <- sample_overlap
      }
      import_samples6 <- anti_join(import_samples5, sample_overlap)
      import_samples7 <- rbind(import_samples6, overlap_df)
      import_samples7 <- import_samples7[with(import_samples7, order(Sect, top_cm)),]
      ##########################################################################
      ##########################################################################
      # what the total volume of the core should be
      section_summary2 <- subset(section_summary, Exp == input$var11 & Site == input$var22 & Hole == input$var33 & Core == input$var44)
      #Create a column of curated length in centimeters
      section_summary2$cm_length <- section_summary2$Curated.length..m.*100
      section_summary2$cm_length <- as.integer(section_summary2$cm_length)
      #Use the length of curated cm to determine how many times to duplicate each row
      
      thelist2 <- list() #make an empty list
      for(i in 1:nrow(section_summary2)){ #step through the BIG dataframe by section
        df_obj <- section_summary2[i,] #make each set of section rows a dataframe
        subsection_summary <- df_obj[rep(seq(nrow(df_obj)), df_obj$cm_length),]
        subsection_summary$top_cm <- 0:(nrow(subsection_summary)-1) #add a column for the top cm measurement in section
        subsection_summary$bottom_cm <- 1:nrow(subsection_summary) #add a column for the bottom cm measurement in section
        thelist2[[i]] <- subsection_summary #store the section-based dataframe to a list
      }
      #Smash all the section-based dataframes together
      summary_all_subsections <- do.call("rbind", thelist2)
      
      #add what the total volume of the section half cm should be
      summary_all_subsections$sectVol <- 13.4 #assumption that everything is Rotary
      summary_all_subsections$sectVol[summary_all_subsections$Type == "H"] <- 17.5
      summary_all_subsections$sectVol[summary_all_subsections$Type == "F"] <- 17.5
      summary_all_subsections$sectVol[summary_all_subsections$Type == "X"] <- 17.5
      summary_all_subsections <- summary_all_subsections[,c(1:6,20:22)]
      summary_all_subsections$bottom_cm <- as.numeric(summary_all_subsections$bottom_cm)

      ##########################################################################
      ####################GRAPH VERSION#########################################
      merged_samp_sect <- merge(import_samples7, summary_all_subsections, 
                                by = c("Exp", "Site", "Hole", "Core", "Type", "Sect", "top_cm", "bottom_cm"), all.y = TRUE)
      merged_samp_sect$newVol2 <- as.numeric(merged_samp_sect$newVol2)
      merged_samp_sect$newVol2[is.na(merged_samp_sect$newVol2)] <- 0
      merged_samp_sect$remainingVol <- merged_samp_sect$sectVol - merged_samp_sect$newVol2
      merged_samp_sect$remainingVol[merged_samp_sect$remainingVol < 0] <- 0
      merged_samp_sect$sampledPct <- (merged_samp_sect$newVol2/merged_samp_sect$sectVol) *100
      merged_samp_sect$sampledPct[merged_samp_sect$remainingVol == 0] <- 100
      merged_samp_sect$sampledPct <- round(merged_samp_sect$sampledPct)
      merged_samp_sect$midpoint_cm <- merged_samp_sect$top_cm + 0.5
      merged_samp_sect
      } else {
        space_holder <- data.frame(matrix(ncol = 0, nrow = 0))
      }
    })
    
    ##String output of desired Sample ID
    output$sampleID <- renderText({
      tmp2 <- filtered2()
      temp2 <- tmp2[1,]
      paste0(temp2$Exp,"-",temp2$Site,temp2$Hole,"-",temp2$Core,temp2$Type)
    })
    
    ##Quickly swap beteen cores
    output$prevCore <- renderUI({
      actionButton("prevCore", 
                   label = "Previous")
    })
    output$nextCore <- renderUI({
      actionButton("nextCore", 
                   label = "Next")
    })
    
    observeEvent(input$prevCore, {
      core <- unique(with(import_samples, Core[Site == input$var22 & Hole == input$var33]))
      current <- which(core == input$var44)
      if(current > 1){
        updateSelectInput(session, "var44",
                          choices = core,
                          selected = core[current - 1])
      }
    })
    
    observeEvent(input$nextCore, {
      core <- unique(with(import_samples, Core[Site == input$var22 & Hole == input$var33]))
      current <- which(core == input$var44)
      if(current < length(core)){
        updateSelectInput(session, "var44",
                          choices = core,
                          selected = core[current + 1])
      }
    })
    
    ##Make the nice table - to show in the app.
    filtered3 <- reactive({
      req(input$var11, input$var22, input$var33, input$var44)
      validate(
        need(nrow(filtered2()) > 0, "There are no samples found for your requested combination."
        )
      )
      
      merged_samp_sect <- filtered2()
      merged_samp_sect2 <- subset(merged_samp_sect, newVol2 != 0)
      merged_samp_sect2 <- merged_samp_sect2[,c(1:12)]
      merged_samp_sect2
    })
    
    ##Make the nice table - to download.
    filtered4 <- reactive({
      req(input$var11, input$var22, input$var33, input$var44)
      pretty_table <- filtered3()
      pretty_table$newVol2 <- round(pretty_table$newVol2, digits = 1)
      pretty_table$remainingVol <- round(pretty_table$remainingVol, digits = 1)
      names(pretty_table)[7] <- "Sample top (cm offset)"
      names(pretty_table)[8] <- "Sample bottom (cm offset)"
      names(pretty_table)[9] <- "Volume sampled (cc)"
      names(pretty_table)[10] <- "Original volume (cc)"
      names(pretty_table)[11] <- "Volume remaining (cc)"
      names(pretty_table)[12] <- "Previously sampled (%)"
      pretty_table
    })
    
    # Graph of the samples taken ----
    output$coolplot <- renderPlot({
      req(input$var11, input$var22, input$var33, input$var44)
      # Sys.sleep(1.5)
      # plot(runif(10))
      df_graph <- filtered2() #make input a dataframe in this chunk
      validate(
        need(nrow(df_graph) > 0, "There are no samples found for your requested combination."
        )
      )
      
      ggplot() +
        geom_col(data = df_graph, aes(x = midpoint_cm, y = sampledPct), fill = "blue", width = 1) +
        scale_x_reverse(expand = c(0,0), limits = c(max(df_graph$midpoint_cm)+5,-2), breaks = c(seq(150, 0, by = -10))) +
        scale_y_continuous(expand = c(0,0), limits = c(0,105), breaks = c(seq(0, 100, by = 10))) +
        labs(y = "% of core sampled", x = "cm offset") +
        coord_flip() +
        theme_bw() +
        theme(plot.margin = margin(0,20,0,20)) +
        facet_wrap(~Sect, nrow = 1)
    })
    
    # Downloadable csv of selected dataset ----
    output$downloadtable2 <- downloadHandler(
      filename = function() {
        paste("GCR_sample_interval", ".csv", sep = "")
      },
      content = function(file) {
        write.csv(filtered4(), file, row.names = FALSE)
      })
    
    #Table output of results; not necessary but makes you feel good and see meters
    output$results2 <- DT::renderDataTable({ #print the table to feel successful
      pretty_table <- filtered3()
      pretty_table$newVol2 <- round(pretty_table$newVol2, digits = 1)
      pretty_table$remainingVol <- round(pretty_table$remainingVol, digits = 1)
      names(pretty_table)[7] <- "Sample top (cm offset)"
      names(pretty_table)[8] <- "Sample bottom (cm offset)"
      names(pretty_table)[9] <- "Volume sampled (cc)"
      names(pretty_table)[10] <- "Original volume (cc)"
      names(pretty_table)[11] <- "Volume remaining (cc)"
      names(pretty_table)[12] <- "Previously sampled (%)"
      DT::datatable(pretty_table,
                    rownames = FALSE,
                    options = list(pageLength = 100,
                                   columnDefs = list(list(className = 'dt-center', targets = "_all")))
      )
    })
################################################################################
################################################################################

}

# Run the application 
shinyApp(ui = ui, server = server)
