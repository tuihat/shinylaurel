#LILY Lithology Search
#started: 27 May 2024
#updated: 3 December 2026
#Laurel Childress; childress@tamu.edu

###############################################################################
# A very basic way to search for lithologies in LILY.

# This application provides a mechanism to search for cores that contain specific
#...lithologies. It also allows the user to determine the lithology for a 
#...specific sample.
###############################################################################

#######################--PACKAGES--#############################################
if(!require(DT)){ #check if the package is installed and sourced
  install.packages("DT") #if not, install the package
  library(DT) #and source the package 
}

if(!require(dplyr)){ #check if the package is installed and sourced
    install.packages("dplyr") #if not, install the package
    library(dplyr) #and source the package 
}

if(!require(shiny)){ #check if the package is installed and sourced
    install.packages("shiny") #if not, install the package
    library(shiny) #and source the package 
}

if(!require(shinyjs)){ #check if the package is installed and sourced
    install.packages("shinyjs") #if not, install the package
    library(shinyjs) #and source the package 
}
################################################################################

####################--IMPORT DATA--#############################################
lith1 <- read.csv("CleanLITH.csv")
lith2 <- read.csv("CleanLITH2.csv")
all_litho <- rbind(lith1, lith2)
exp_choices <- c("320", "321", "323", "324", "318", "327", "329", "330", "334", "335", "336", "339", "340", "342", "344", "345", "341", "346", "349", "350", "351", "352", "353", "354", "355", "356", "359", "360", "361", "362", "363", "366", "367", "368", "371", "369", "372", "374", "375", "376", "368X", "379")
uni_prefix <- sort(unique(all_litho$Prefix), decreasing = FALSE)
uni_princ <- sort(unique(all_litho$Principal), decreasing = FALSE)
uni_suffix <- sort(unique(all_litho$Suffix), decreasing = FALSE)
################################################################################

####################--USER INTERFACE--##########################################
ui <- fluidPage(navbarPage("LILY Database", #title of the whole app
                           id = "main_tabs",
                           ##################################--HOME PAGE TAB
                           tabPanel("Home", 
                                    value = "home",
                                    h3("LILY Database - Lithology Search Tool"),
                                    h5("During each expedition of the International Ocean Discovery Program and its precursor, the
Integrated Ocean Drilling Program (jointly referred to as IODP), vast arrays of data are collected from drill cores. The lithology of all cores is described based on visual characteristics of the surface of split cores, visual examination of smear slides and thin sections, and compositional or mineralogical information derived from geochemical analyses. Basic lithologic information from this complex array of descriptive information is searchable using the LILY database."),
                                    br(),
                                    h5("For more information on the LILY database and to explore further, visit the",
                                        a("About LILY", 
                                        href = "https://shinylaurel.com/shiny/LILY_overview/"), "webpage."),
                                    hr(),
                                    fluidRow(
                                      column(width = 4,
                                             h4(actionLink("go_to_bylitho", "Search by Lithology")),
                                             h5("Search the LILY database by any combination of prefix, principal, and suffix lithologies."),
                                             br(),
                                             h4(actionLink("go_to_bysample", "Search by Sample")),
                                             h5("Use a specific location within core material (Expedition/Site/Hole/Core/Section/cm) of the LILY database and return the lithology of that point.")),
                                      column(width = 8)
                                    ),
                                    hr(),
                                    tags$i("These are not official GCR applications 
                                    and functionality is not guaranteed. User assumes all risk."),
                                    br(),
                                    tags$i("Questions, comments, concerns, compliments: shinylaurelwebmaster@gmail.com"),
                                    br(),
                                    tags$i("This app can be cited by",
                                           a("https://doi.org/10.5281/zenodo.10498831", 
                                             href = "https://doi.org/10.5281/zenodo.10498831"))
                           ), #end of tab panel
                           ##################################--SEARCH BY LITHO TAB
           tabPanel("Search by Lithology",
                    value = "bylitho",
                    #Define custom page visualizations
                    tags$head(tags$style(HTML("
                 .multicol { 
                   height: 400px;
                   -webkit-column-count: 3; /* Chrome, Safari, Opera */ 
                   -moz-column-count: 3;    /* Firefox */ 
                   column-count: 3; 
                   -moz-column-fill: auto;
                   -column-fill: auto;
                 } 
                 "))),
                  titlePanel("Search by Lithology"),
                  sidebarLayout(
                      sidebarPanel("Select expeditions:",
                                   br(),
                                   actionButton("selectall", label="Select/Deselect All", style = "margin: 15px;"),
                                   tags$div(align = 'left', 
                                            class = 'multicol',
                          checkboxGroupInput(inputId = "exps", label = NULL, 
                                             choices =  exp_choices, selected = exp_choices)),
                          width = 3),
                      mainPanel(br(),
                        h4("Enter search terms:"),
                        h5("Type lithologies into the text fields."),
                        br(),
                        h5("Searches are independent (a full lithology is not required to contain all terms), and each text field can support multiple search terms."),
                        br(),
                        fluidRow(
                          # column(width = 2, checkboxInput(inputId = "prefix_check", label = "Prefix", value = TRUE)),
                          column(width = 12, selectizeInput("prefix_in", label = "Prefix",
                                                            choices = paste0(uni_prefix), multiple = TRUE))
                        ),
                        fluidRow(
                          # column(width = 2, checkboxInput(inputId = "princ_check", label = "Principal", value = TRUE)),
                          column(width = 12, selectizeInput("princ_in", label = "Principal",
                                                            choices = paste0(uni_princ), multiple = TRUE))
                        ),
                        fluidRow(
                          # column(width = 2, checkboxInput(inputId = "suffix_check", label = "Suffix", value = TRUE)),
                          column(width = 12, selectizeInput("suffix_in", label = "Suffix",
                                                            choices = paste0(uni_suffix), multiple = TRUE))
                        ),
                        br(),
                        actionButton("goButton1", "Search"),
                        fluidRow(
                          column(width = 11),
                          column(width = 1, downloadButton("downloadresult1", "Download Results"))
                        ),
                        hr(),
                        DT::dataTableOutput("concat_df", width = 1400)
                                )
                    ),
                  br(),
                  hr(style = "border-top: 1px solid #000000;"), #horizontal line
                  tags$i("These are not official GCR/IODP-JRSO applications and functionality is 
                            not guaranteed. User assumes all risk."), #italic disclaimer
                  br(),
                  tags$i("Questions, comments, concerns, compliments: shinylaurelwebmaster@gmail.com"),
                  br(),
                  tags$i("This app can be cited by",
                         a("https://doi.org/10.5281/zenodo.10498831", 
                           href = "https://doi.org/10.5281/zenodo.10498831"))
                  ),#end of tab panel
           ##################################--SEARCH BY SAMPLE TAB
           tabPanel("Search by Sample",
                    value = "bysample",
                    titlePanel("Search by Sample"),
                    h5("This app will return the lithology of a specific point in core material."),
                    h5("To use this app enter an expedition, site, hole, core, section, and offset (cm) value."),
                    hr(),
                    sidebarLayout(
                      sidebarPanel(
                        selectInput('var11', 'Expedition', 
                                    choices = exp_choices),
                        selectInput('var22', 'Select Site', 'placeholder11'),
                        selectInput('var33', 'Select Hole', 'placeholder22'),
                        selectInput('var44', 'Select Core', 'placeholder33'),
                        selectInput('var55', 'Select Section', 'placeholder44'),
                        numericInput("offset1", "Offset (cm):", value = 1)),
                      mainPanel(
                        h2("Your sample is:"),
                        textOutput("lithoMatchResult"),
                        tags$head(tags$style(HTML("#lithoMatchResult {font-size: 30px;}")))
                      )),
                    br(),
                    hr(style = "border-top: 1px solid #000000;"), #horizontal line
                    tags$i("These are not official GCR/IODP-JRSO applications and functionality is 
                            not guaranteed. User assumes all risk."), #italic disclaimer
                    br(),
                    tags$i("Questions, comments, concerns, compliments: shinylaurelwebmaster@gmail.com"),
                    br(),
                    tags$i("This app can be cited by",
                           a("https://doi.org/10.5281/zenodo.10498831", 
                             href = "https://doi.org/10.5281/zenodo.10498831"))
                    )#end of tab panel
           ))
################################################################################

#####################--SERVER FUNCTIONS-########################################
server <- function(input, output, session) {
  ####################--HOME PAGE TAB NAVIGATION--##############################
  observeEvent(input$go_to_bylitho, {
    updateTabsetPanel(
      session = session, 
      inputId = "main_tabs", #target the parent container
      selected = "bylitho" #target the specific tabPanel value
    )
  })
  
  observeEvent(input$go_to_bysample, {
    updateTabsetPanel(
      session = session, 
      inputId = "main_tabs", #target the parent container
      selected = "bysample" #target the specific tabPanel value
    )
  })
  
  #################--SEARCH BY LITHOLOGY TAB FUNCTIONS--########################     
  reportResults <- eventReactive(input$goButton1, {
    filter_exp <- all_litho[all_litho$Exp %in% input$"exps", ]
    filter_prefix <- filter_exp[filter_exp$Prefix %in% input$"prefix_in" | 
                                  filter_exp$Principal %in% input$"princ_in" | 
                                  filter_exp$Suffix %in% input$"suffix_in", ]
  })
  ##################################--Select all/none
  observe({
    if (input$selectall > 0) {
      if (input$selectall %% 2 == 0){
        updateCheckboxGroupInput(session=session, inputId="exps",
                                 choices = exp_choices,
                                 selected = exp_choices)
      }
      else {
        updateCheckboxGroupInput(session=session, inputId="exps",
                                 choices = exp_choices,
                                 selected = c())
      }}
  })
  ##################################--Generate data table
  output$concat_df <- DT::renderDataTable({
    pretty_table <- reportResults()
    pretty_table <- pretty_table[,c(18,1:17,19:26)]
    pretty_table <- pretty_table[order(factor(pretty_table$Exp, levels=exp_choices), pretty_table$Site, pretty_table$Hole),]
    round(pretty_table$Latitude..DD., digits = 4)
    round(pretty_table$Longitude..DD., digits = 4)
    names(pretty_table)[1] <- "Full Lithology"
    names(pretty_table)[7] <- "Section"
    names(pretty_table)[8] <- "A/W"
    names(pretty_table)[12] <- "Top offset (cm)"
    names(pretty_table)[13] <- "Bottom offset (cm)"
    names(pretty_table)[14] <- "Top depth (CSF-A m)"
    names(pretty_table)[15] <- "Bottom depth (CSF-A m)"
    names(pretty_table)[19] <- "Simplified Lithology"
    names(pretty_table)[20] <- "Lithology Type"
    names(pretty_table)[21] <- "Degree of Consolidation"
    names(pretty_table)[22] <- "Lithology Subtype"
    names(pretty_table)[23] <- "Expanded Core Type"
    names(pretty_table)[24] <- "Latitude (DD)"
    names(pretty_table)[25] <- "Longitude (DD)"
    names(pretty_table)[26] <- "Water depth (mbsl)"
    DT::datatable(pretty_table, options = list(pageLength = 10, scrollX = TRUE), rownames= FALSE)%>% 
      formatRound(columns = c(24:25), digits = 4)
  })
  ##################################--Downloadable data table
  nice_download <- reactive({
    pretty_table <- reportResults()
    pretty_table <- pretty_table[,c(18,1:17,19:26)]
    pretty_table <- pretty_table[order(factor(pretty_table$Exp, levels=exp_choices), pretty_table$Site, pretty_table$Hole),]
    round(pretty_table$Latitude..DD., digits = 4)
    round(pretty_table$Longitude..DD., digits = 4)
    names(pretty_table)[1] <- "Full Lithology"
    names(pretty_table)[7] <- "Section"
    names(pretty_table)[8] <- "A/W"
    names(pretty_table)[12] <- "Top offset (cm)"
    names(pretty_table)[13] <- "Bottom offset (cm)"
    names(pretty_table)[14] <- "Top depth (CSF-A m)"
    names(pretty_table)[15] <- "Bottom depth (CSF-A m)"
    names(pretty_table)[19] <- "Simplified Lithology"
    names(pretty_table)[20] <- "Lithology Type"
    names(pretty_table)[21] <- "Degree of Consolidation"
    names(pretty_table)[22] <- "Lithology Subtype"
    names(pretty_table)[23] <- "Expanded Core Type"
    names(pretty_table)[24] <- "Latitude (DD)"
    names(pretty_table)[25] <- "Longitude (DD)"
    names(pretty_table)[26] <- "Water depth (mbsl)"
    final_version <- pretty_table
  })
  
  ##################################--Download handler for data table
  output$downloadresult1 <- downloadHandler(
    filename = function() {
      paste("LILY_search", ".csv", sep = "")
    },
    content = function(file) {
      write.csv(nice_download(), file, row.names = FALSE)
    })
  
  ####################--SEARCH BY SAMPLE TAB FUNCTIONS--########################
  
  ##################################--User inputs
  toListen <- reactive({
    list(input$var11, input$var22, input$var33)
  })
  
  toListen2 <- reactive({
    list(input$var11, input$var22, input$var33, input$var44)
  })
  
  observe({ #use Exp to limit Site choices
    updateSelectInput(session, "var22", choices = with(all_litho, Site[Exp == input$var11]))
    reset("offset1")
  })
  
  observeEvent(input$var22, { #use Site to limit Hole choices
    column_levels <- with(all_litho, Hole[Site == input$var22])
    updateSelectInput(session, "var33", choices = column_levels)
    reset("offset1")
  })
  
  observeEvent(toListen(), { #use Site and Hole to limit Core choices
    column_levels <- with(all_litho, Core[Site == input$var22 & Hole == input$var33])
    updateSelectInput(session, "var44", choices = column_levels)
    reset("offset1")
  })
  
  observeEvent(toListen2(), { #use Site and Hole and Core to limit section choices
    column_levels <- with(all_litho, Sect[Site == input$var22 & Hole == input$var33 & Core == input$var44])
    updateSelectInput(session, "var55", choices = column_levels)
    reset("offset1")
  })
  
  ##################################--Result statement
   output$lithoMatchResult <- reactive({
       match1 <- subset(all_litho, Exp == input$var11)
       match1 <- subset(match1, Site == input$var22)
       match1 <- subset(match1, Hole == input$var33)
       match1 <- subset(match1, Core == input$var44)
       match1 <- subset(match1, Sect == input$var55)
       tmp <- match1 %>%
           filter(Top.offset..cm. <= input$offset1, input$offset1 < Bottom.offset..cm.)
       value <- tmp$Full.Lithology
       if(length(value) < 1){
           oops <- paste0("not described within DESClogik. Please see the expedition Proceedings Volume for more information.")
       } else {
           value <- value
       }
   })
    
}    
# Run the application 
shinyApp(ui = ui, server = server)
