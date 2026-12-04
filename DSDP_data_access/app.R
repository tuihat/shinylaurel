#DSDP Data Access
#started: 7 August 2026
#updated: 7 August 2026
#Laurel Childress; childress@tamu.edu

###############################################################################
# This application provides users with access to DSDP data previous hosted
#...online by NOAA NCEI at https://www.ngdc.noaa.gov/mgg/geology/dsdp/dsdpcdv2.htm
#...NOAA NCEI have indicated they intend to restore online access to DSDP data,
#...but the timeline for this is unclear.
###############################################################################

#######################--PACKAGES--#############################################
if(!require(shiny)){ #check if the package is installed and sourced
  install.packages("shiny") #if not, install the package
  library(shiny) #and source the package
}

if(!require(shinyjs)){ #check if the package is installed and sourced
  install.packages("shinyjs") #if not, install the package
  library(shinyjs) #and source the package 
}

if(!require(bslib)){ #check if the package is installed and sourced
  install.packages("bslib") #if not, install the package
  library(bslib) #and source the package 
}

if(!require(shinybusy)){
  install.packages("shinybusy")
  library(shinybusy) #ocupado; come back later
}

if(!require(dplyr)){ #check if the package is installed and sourced
  install.packages("dplyr") #if not, install the package
  library(dplyr) #and source the package 
}

if(!require(data.table)){ #check if the package is installed and sourced
  install.packages("data.table") #if not, install the package
  library(data.table) #and source the package 
}
################################################################################

####################--IMPORT DATA--#############################################
file_list_codes <- read.csv("file_list_codes.csv")
file_list_doc <- read.csv("file_list_documentation.csv")
file_list_allmeta <- read.csv("file_list_metadata_all.csv")
file_list_data <- read.csv("file_list_data.csv")
alpha_data_types <- sort(file_list_data$data_type)
DSDP_site <- read.csv("DSDP_coords_LIMS.csv")
DSDP_site_list <- unique(DSDP_site$Site)
################################################################################

####################--USER INTERFACE--##########################################
ui <- fluidPage(useShinyjs(), 
                #Define custom background, foreground, and primary branding colors
                theme = bs_theme(
                  bg = "#EAE3D2", #body background color
                  fg = "#231F1A", #body text color
                  primary = "#C0932B" #primary theme color (applies to navbar selection)
                ),
                navbarPage("DSDP Data", #title of the whole app
                           id = "main_tabs",
                ##################################--HOME PAGE TAB
                           tabPanel("Home", 
                                    value = "home",
                                    h3("Deep Sea Drilling Project (DSDP) Data"),
                                    h6("Deep Sea Drilling Project (DSDP) data previously
                                       hosted online at NOAA NCEI (National Centers for Environmental Information;",
                                        a("https://www.ngdc.noaa.gov/mgg/geology/dsdp/", 
                                        href = "https://www.ngdc.noaa.gov/mgg/geology/dsdp/"), ") is
                                       currently (July 2026) unavailable for download. Data files and
                                       metadata (documentation and code files) previously available on
                                       the NCEI website are now available here."),
                                    hr(),
                                    h3("Accessing Data"),
                                    br(),
                                    fluidRow(
                                      column(width = 3,
                                        h4(actionLink("go_to_bysite", "Data by Site")),
                                        h6("Data can be downloaded at the Leg-Site level for each data type."),
                                        br(),
                                        h4(actionLink("go_to_bytype", "Data by Type")),
                                        h6("All DSDP data is available by data type. Preview and download all data types.")),
                                      column(width = 9,
                                             br(),
                                             downloadButton("download_data_zip_home", "Download all data"))
                                    ),
                                    hr(),
                                    fluidRow(
                                      column(width = 3,
                                        h4(actionLink("go_to_metadata", "Documentation & Metatdata")),
                                        h6("Download the associated documentation files, code files,
                                       and other metatdata.")),
                                      column(width = 9, 
                                        downloadButton("download_meta_zip_home", "Download all metadata"))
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
                ##################################--DATA BY SITE TAB
                           tabPanel("Data by Site",
                                    value = "bysite",
                                    h3("Data by Site"),
                                    h6("Deep Sea Drilling Project (DSDP) data is available
                                       for download by site for each data type. Preview and download options are available."),
                                    hr(),
                                    fluidRow(
                                      column(width = 4,
                                        selectInput('var1', 'Leg', choices = c("choose Leg first" = "", unique(DSDP_site$Exp))),
                                        selectInput('var2', 'Site', 'placeholder1', multiple = TRUE),
                                        selectInput('var_data', 'Data type', choices = alpha_data_types)
                                      ),
                                      column(width = 8,
                                             div(
                                               style = "display: flex; justify-content: center;",
                                        downloadButton("download_site_data", "Download selected site data")),
                                        br(), br(),
                                        DT::dataTableOutput("data_site_table")
                                      )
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
                ##################################--DATA BY TYPE TAB
                           tabPanel("Data by Type",
                                    value = "bytype",
                                    h3("Data by Type"),
                                    fluidRow(
                                      column(width = 5, align = "center",
                                             h6("Download all data (.zip) or click on a data type
                                             to preview the data and download it individually."),
                                             br(),
                                             downloadButton("download_data_zip", "Download all data"),
                                             hr(),
                                             uiOutput("button_list_datapreview")
                                             ),
                                      column(width = 7,
                                             div(
                                               style = "display: flex; justify-content: center;",
                                               downloadButton(outputId = "downloaddatafile", label = "Download this file")),
                                             br(), br(),
                                             verbatimTextOutput("click_data"),
                                             br(),
                                             DT::dataTableOutput("data_preview_table") #display the results)
                                    )),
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
                ##################################--METADATA TAB
                           tabPanel("Metadata",
                                    value = "metadata",
                                    h3("Documentation and Metadata"),
                                    fluidRow(
                                      column(width = 5,
                                            h6("Download all documentation (.zip) or click on a data type
                                             to preview the documentation and download it individually."),
                                            br(),
                                            div(
                                              style = "display: flex; justify-content: center;",
                                            downloadButton("download_meta_zip", "Download all metadata")),
                                            hr(),
                                            fluidRow(
                                              column(width = 6, align = "center",
                                                     h4("Documentation Files"),
                                                     uiOutput("button_list_metadoc")), #placeholder for the dynamic buttons
                                              column(width = 6,  align = "center",
                                                     h4("Code Files"),
                                                     uiOutput("button_list_metacode"))
                                            )),
                                      column(width = 7,
                                             div(
                                               style = "display: flex; justify-content: center;",
                                             downloadButton(outputId = "downloadmetafile", label = "Download this file")),
                                             br(), br(),
                                          verbatimTextOutput("click_result"),
                                          div(
                                            style = "background-color: #3E5266 !important; color: #F7F4EC; padding: 15px; 
                                            border-radius: 5px; height: 800px; overflow-y: auto;",
                                            verbatimTextOutput("text_file_content"))
                                      )
                                    ),
                                    hr(),
                                    tags$i("These are not official GCR applications 
                                    and functionality is not guaranteed. User assumes all risk."),
                                    br(),
                                    tags$i("Questions, comments, concerns, compliments: shinylaurelwebmaster@gmail.com"),
                                    br(),
                                    tags$i("This app can be cited by",
                                           a("https://doi.org/10.5281/zenodo.10498831", 
                                             href = "https://doi.org/10.5281/zenodo.10498831")),
                                    tags$head(
                                      tags$style(HTML("
                                      /* Define your standard hover color */
                                        .custom-btn:hover {
                                          background-color: #3E5266 !important;
                                          color: white !important;
                                        }
                                        
                                        /* Mirror the hover style for the last clicked button */
                                        .custom-btn.btn-selected {
                                          background-color: #3E5266 !important;
                                          color: white !important;
                                        }
                                        
                                        /* Mirror the hover style for the last clicked button */
                                        .custom-btn {
                                          background-color: #EAE3D2 !important;
                                          color: #231F1A !important;
                                        }
                                        
                                      body { zoom: 80%; }
                                        #text_file_content {
                                          background-color: #3E5266 !important; color: #F7F4EC; /* Text color (White) */
                                        }"
                                      ))),
                                    tags$script(HTML("
                                        $(document).on('click', '.custom-btn', function() {
                                          // Remove the selected class from all custom buttons
                                          $('.custom-btn').removeClass('btn-selected');
                                          // Add the class to the clicked button
                                          $(this).addClass('btn-selected');
                                        });
                                      "))
                           ) #end of tab panel
                )) #end of navbarpage and fluidpage
################################################################################

#####################--SERVER FUNCTIONS-########################################
server <- function(input, output, session) {
  ####################--HOME PAGE TAB NAVIGATION################################
  observeEvent(input$go_to_bysite, {
    updateTabsetPanel(
      session = session, 
      inputId = "main_tabs", #target the parent container
      selected = "bysite" #target the specific tabPanel value
    )
  })
  
  observeEvent(input$go_to_bytype, {
    updateTabsetPanel(
      session = session, 
      inputId = "main_tabs", #target the parent container
      selected = "bytype" #target the specific tabPanel value
    )
  })
  
  observeEvent(input$go_to_metadata, {
    updateTabsetPanel(
      session = session, 
      inputId = "main_tabs", #target the parent container
      selected = "metadata" #target the specific tabPanel value
    )
  })
  
  ################--HOME PAGE TAB - ZIP DOWNLOAD DATA--#########################
  output$download_data_zip_home <- downloadHandler(
    filename = function() {
      # The name the file will have when saved by the user
      "DSDP_data.zip"
    },
    content = function(file) {
      # Path to your existing ZIP file on the server / local directory
      existing_file_path <- "DSDP_data.zip"
      
      # Copy the existing file to the temporary 'file' path provided by Shiny
      file.copy(existing_file_path, file)
    },
    contentType = "application/zip"
  )
  ################--HOME PAGE TAB - ZIP DOWNLOAD METADATA--#####################
  output$download_meta_zip_home <- downloadHandler(
    filename = function() {
      # The name the file will have when saved by the user
      "DSDP_metadata.zip"
    },
    content = function(file) {
      # Path to your existing ZIP file on the server / local directory
      existing_file_path <- "DSDP_metadata.zip"
      
      # Copy the existing file to the temporary 'file' path provided by Shiny
      file.copy(existing_file_path, file)
    },
    contentType = "application/zip"
  )

  ####################--DATA BY SITE TAB FUNCTIONS--############################
  
  observe({ #Limit site choices based on Expedition choice  
    updateSelectInput(session, "var2", choices = with(DSDP_site, Site[Exp == input$var1]))
  })

  ##################################--Filter data
  filtered <- reactive({
    chosen_data <- file_list_data %>%
      filter(input$var_data == data_type) %>%
      pull(file_name)
    chosen_data
    
    pick_data <- fread(paste0("data/", chosen_data), sep = "\t", fill=TRUE, quote="")
    #get the rows that match the Exp, Site, Hole
    the_chosen <- subset(pick_data, leg == input$var1)
    the_chosen2 <- subset(the_chosen, site %in% input$var2) #narrow down to site(s)
    the_chosen2
  })
  
  output$data_site_table <- DT::renderDataTable({ #print the table to feel successful
    # Replace with the path to your plain text file
    pretty_table <- filtered()
    
    DT::datatable(pretty_table, rownames = FALSE, 
                  options = list(language = list(zeroRecords = "No matching records found. Please adjust your filters."),
                                 pageLength = 5, scrollX = TRUE))
  })
  ##################################--Download data
  output$download_site_data <- downloadHandler(
    filename = function() {
      get_site <- paste(input$var2, collapse = "_")
      get_leg <- input$var1
      get_datatype <- input$var3
      paste("DSDP",get_datatype,"-Leg",get_leg,"-Site",get_site, ".csv", sep = "")
    },
    content = function(file) {
      write.csv(filtered(), file, row.names = FALSE)
    })
    
  ####################--DATA BY TYPE TAB FUNCTIONS--############################
  ##################################--Preview buttons
  output$button_list_datapreview <- renderUI({
    button_elements_dp <- lapply(seq_len(nrow(file_list_data)), function(h) {
      actionButton(
        inputId = file_list_data$unique_ID[h], 
        label = file_list_data$data_type[h], 
        class = "custom-btn",
        style = "margin-bottom: 5px; display: block; font-size: 70%;"
      )
    })
    do.call(tagList, button_elements_dp)
  })
  
  #track which button was clicked using a reactive value
  clicked_datapreview <- reactiveVal("None")
  clicked_datapreview2 <- reactiveVal("None")
  
  #create observers for each button dynamically
  observe({
    lapply(seq_len(nrow(file_list_data)), function(h) {
      btn_id_dp <- file_list_data$unique_ID[h]
      btn_label_dp <- file_list_data$data_type[h]
      
      observeEvent(input[[btn_id_dp]], {
        clicked_datapreview(btn_id_dp)
        clicked_datapreview2(btn_label_dp)
      }, ignoreInit = TRUE)
    })
  })
  
  output$click_data <- renderPrint({
    cat("Currently selected:", clicked_datapreview2())
  })

  ##################################--Preview table
  output$data_preview_table <- DT::renderDataTable({ #print the table to feel successful
    # Replace with the path to your plain text file
    chosen_file <- clicked_datapreview()
    
    # show the modal window
    get_filename <- file_list_data %>%
      filter(unique_ID == chosen_file) %>%
      pull(file_name)
    
    file_path <- file.path("data", get_filename)
    
    data_file <- try(fread(file_path, sep = "\t", fill=TRUE, quote=""), silent = TRUE)
    if (inherits(data_file, "try-error")) {
      return(NULL) 
    }
    
    data_file
    DT::datatable(data_file, options = list(pageLength = 5, scrollX = TRUE), rownames = FALSE)
  })
  
  ##################################--Zip data download
  output$download_data_zip <- downloadHandler(
    filename = function() {
      # The name the file will have when saved by the user
      "DSDP_data.zip"
    },
    content = function(file) {
      # Path to your existing ZIP file on the server / local directory
      existing_file_path <- "DSDP_data.zip"

      # Copy the existing file to the temporary 'file' path provided by Shiny
      file.copy(existing_file_path, file)
    },
    contentType = "application/zip"
  )
  ##################################--Individual file data download
  output$downloaddatafile <- downloadHandler(
    
    filename = function() {
      chosen_file <- clicked_datapreview()
      
      get_filename <- file_list_data %>%
        filter(unique_ID == chosen_file) %>%
        pull(file_name)
      get_filename
    },
    content = function(file) {
      # Replace with the path to your plain text file
      chosen_file <- clicked_datapreview()
      
      get_filename <- file_list_data %>%
        filter(unique_ID == chosen_file) %>%
        pull(file_name)
      
      file_path <- file.path("data", get_filename)
      
      file.copy(file_path, file)
    }
  )

  ####################--METADATA TAB FUNCTIONS--############################
  output$text_file_content <- renderText({
    req(clicked_metadata() != "None") 
    
    # Replace with the path to your plain text file
    chosen_ID <- clicked_metadata()
    
    chosen_file <- file_list_allmeta %>%
      filter(unique_ID == chosen_ID) %>%
      pull(file_name)
    
    meta_folder <- file_list_allmeta %>%
      filter(unique_ID == chosen_ID) %>%
      pull(meta_type)
    
    file_path <- file.path(meta_folder, chosen_file)
    
    # Check if file exists to prevent app crash
    if (!file.exists(file_path)) {
      return("Click on a file to preview.")
    }
    
    # Read file lines and combine them into a single string separated by newlines
    lines <- readLines(file_path, warn = FALSE)
    paste(lines, collapse = "\n")
  })
  
  ##################################--Documentation buttons
  output$button_list_metadoc <- renderUI({ #Generate the buttons based on the dataframe columns
    button_elements_md <- lapply(seq_len(nrow(file_list_doc)), function(h) {
      actionButton(
        inputId = file_list_doc$unique_ID[h], 
        label = file_list_doc$data_type[h], 
        class = "custom-btn",
        style = "margin-bottom: 5px; display: block; font-size: 70%;"
      )
    })
    do.call(tagList, button_elements_md)
  })
  
  #track which button was clicked using a reactive value
  clicked_metadata <- reactiveVal("None")
  clicked_metadata2 <- reactiveVal("None")
  
  #create observers for each button dynamically
  observe({
    lapply(seq_len(nrow(file_list_doc)), function(h) {
      btn_id_md <- file_list_doc$unique_ID[h]
      btn_label_md <- file_list_doc$data_type[h]
      
      observeEvent(input[[btn_id_md]], {
        clicked_metadata(btn_id_md)
        clicked_metadata2(btn_label_md)
      }, ignoreInit = TRUE)
    })
  })
  
  output$click_result <- renderPrint({
    cat("Currently selected:", clicked_metadata2())
  })
  
  ##################################--Metadata codes buttons
  output$button_list_metacode <- renderUI({ #Generate the buttons based on the dataframe columns
    button_elements_mc <- lapply(seq_len(nrow(file_list_codes)), function(l) {
      actionButton(
        inputId = file_list_codes$unique_ID[l], 
        label = file_list_codes$data_type[l], 
        class = "custom-btn",
        style = "margin-bottom: 5px; display: block; font-size: 70%;"
      )
    })
    do.call(tagList, button_elements_mc)
  })
  
  #create observers for each button dynamically
  observe({
    lapply(seq_len(nrow(file_list_codes)), function(l) {
      btn_id_mc <- file_list_codes$unique_ID[l]
      btn_label_mc <- file_list_codes$data_type[l]
      
      observeEvent(input[[btn_id_mc]], {
        clicked_metadata(btn_id_mc)
        clicked_metadata2(btn_label_mc)
      }, ignoreInit = TRUE)
    })
  })
  
  ##################################--Zip download metadata
  output$download_meta_zip <- downloadHandler(
    filename = function() {
      # The name the file will have when saved by the user
      "DSDP_metadata.zip"
    },
    content = function(file) {
      # Path to your existing ZIP file on the server / local directory
      existing_file_path <- "DSDP_metadata.zip"
      
      # Copy the existing file to the temporary 'file' path provided by Shiny
      file.copy(existing_file_path, file)
    },
    contentType = "application/zip"
  )
  ##################################--Individual file download metadata
  output$downloadmetafile <- downloadHandler(
    filename = function() {
      chosen_ID <- clicked_metadata()
      
      chosen_file <- file_list_allmeta %>%
        filter(unique_ID == chosen_ID) %>%
        pull(file_name)
      return(chosen_file)
    },
    content = function(file) {
      # Replace with the path to your plain text file
      chosen_ID <- clicked_metadata()
      
      chosen_file <- file_list_allmeta %>%
        filter(unique_ID == chosen_ID) %>%
        pull(file_name)
      
      meta_folder <- file_list_allmeta %>%
        filter(unique_ID == chosen_ID) %>%
        pull(meta_type)
      
      file_path <- file.path(meta_folder, chosen_file)
      
      file.copy(file_path, file)
    }
  )
  
}

shinyApp(ui = ui, server = server)
                                    
                                    