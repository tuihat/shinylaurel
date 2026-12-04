#LILY - Basic Statistics - PRINCIPAL LITHOLOGY VERSION
#started: 14 August 2026
#updated: 3 December 2026
#Laurel Childress; childress@tamu.edu

###############################################################################
# This application provides users with access to basic statistics from the
#...LILY database. Based on a specific data type observable (example: bulk density)
#...the user can explore distribution data across principal lithologies.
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

if(!require(ggplot2)){ #check if the package is installed and sourced
  install.packages("ggplot2") #if not, install the package
  library(ggplot2) #and source the package 
}
###############################################################################

####################--IMPORT DATA--#############################################
basic_stats <- read.csv("merged_basic_stats.csv")
hist_tables <- read.csv("merged_hist_tables.csv")
###############################################################################

####################--USER INTERFACE--##########################################
ui <- fluidPage(useShinyjs(), #to use shinyjs
                # Define custom background, foreground, and primary branding colors
                theme = bs_theme(
                  bg = "#EAE3D2", #body background color
                  fg = "#231F1A", # body text color
                  primary = "#C0932B" #primary theme color
                ),
                #################--TITLE AND INSTRUCTIONS--#####################
                titlePanel("LILY - Basic Statistics by Lithology"), #page title
                #layout_columns() can be invoked for cards if the layout is wonky.
                hr(style = "margin-top: 15px; margin-bottom: 10px;"),
                  h5("Use this application to explore the ranges of many types of 
                     data measurements across a wide variety of lithologies."),
                  div(style = "margin-bottom: 15px;"),
                  h6("1. Choose a data category (Chemistry, Color, Magnetism, Physical Properties)."),
                  h6("2. Choose a data type (e.g. - MAD, moisture and density)
                  and then choose a measurement (e.g. - bulk density)."),
                  h6("3. By default the statistics and a histogram are shown for 
                  all lithologies. Choose a different lithology to
                  explore the dataset in more detail."),
                  br(),
                  h6(HTML("Four identical panels are offered so that multiple data types or lithologies
                     can be viewed side-by-side. Data presented here are derived from the LILY Database. For further details
                     about LILY please see our <a href='https://shinylaurel.com/shiny/LILY_overview/'>overview page</a>.")),
                hr(style = "margin-top: 15px; margin-bottom: 10px;"),
                
                ######################--FOUR DATA PANELS--######################
                  fluidRow(
                    column(width = 6,
                           card(
                             card_header("Data Panel 1"), #PANEL 1
                             fluidRow(
                               column(width = 6,
                                      selectInput('data_cat1', 'Data category:',
                                                  choices = c("choose first" = "", sort(unique(basic_stats$data_category))))),
                               column(width = 6,
                                      selectInput('lith1', 'Lithology:', 'Choose lithology'))
                             ),
                             fluidRow(
                               column(width = 6,
                                      selectInput('BIGDATA1', 'Data type:', 'Choose data type')),
                               column(width = 6,
                                      selectInput('data_obs1', 'Measurement:', 'Choose data'))
                             ),
                             fluidRow(class = "d-flex align-items-center",
                                      column(width = 6,
                                             plotOutput("graph1")
                                      ),
                                      column(width = 6,
                                             verbatimTextOutput("min1"),
                                             verbatimTextOutput("max1"),
                                             verbatimTextOutput("n1"),
                                             verbatimTextOutput("mean1"),
                                             verbatimTextOutput("stddev1"))
                             ),
                             card_footer(
                               textOutput("quickcombo1")
                             )
                           )),
                    column(width = 6,
                           card(
                             card_header("Data Panel 2"), #PANEL 2
                             fluidRow(
                               column(width = 6,
                                      selectInput('data_cat2', 'Data category:',
                                                  choices = c("choose first" = "", sort(unique(basic_stats$data_category))))),
                               column(width = 6,
                                      selectInput('lith2', 'Lithology:', 'Choose lithology'))
                               ),
                             fluidRow(
                               column(width = 6,
                                      selectInput('BIGDATA2', 'Data type:', 'Choose data type')),
                               column(width = 6,
                                      selectInput('data_obs2', 'Measurement:', 'Choose data'))
                             ),
                             fluidRow(class = "d-flex align-items-center",
                               column(width = 6,
                                      plotOutput("graph2")
                             ),
                               column(width = 6,
                                      verbatimTextOutput("min2"),
                                      verbatimTextOutput("max2"),
                                      verbatimTextOutput("n2"),
                                      verbatimTextOutput("mean2"),
                                      verbatimTextOutput("stddev2"))
                             ),
                             card_footer(
                               textOutput("quickcombo2")
                             )
                           ))
                  ),
                  br(), br(),
                  fluidRow(
                    column(width = 6,
                           card(
                             card_header("Data Panel 3"), #PANEL 3
                             fluidRow(
                               column(width = 6,
                                      selectInput('data_cat3', 'Data category:',
                                                  choices = c("choose first" = "", sort(unique(basic_stats$data_category))))),
                               column(width = 6,
                                      selectInput('lith3', 'Lithology:', 'Choose lithology'))
                             ),
                             fluidRow(
                               column(width = 6,
                                      selectInput('BIGDATA3', 'Data type:', 'Choose data type')),
                               column(width = 6,
                                      selectInput('data_obs3', 'Measurement:', 'Choose data'))
                             ),
                             fluidRow(class = "d-flex align-items-center",
                                      column(width = 6,
                                             plotOutput("graph3")
                                      ),
                                      column(width = 6,
                                             verbatimTextOutput("min3"),
                                             verbatimTextOutput("max3"),
                                             verbatimTextOutput("n3"),
                                             verbatimTextOutput("mean3"),
                                             verbatimTextOutput("stddev3"))
                             ),
                             card_footer(
                               textOutput("quickcombo3")
                             )
                           )),
                    column(width = 6,
                           card(
                             card_header("Data Panel 4"), #PANEL 4
                             fluidRow(
                               column(width = 6,
                                      selectInput('data_cat4', 'Data category:',
                                                  choices = c("choose first" = "", sort(unique(basic_stats$data_category))))),
                               column(width = 6,
                                      selectInput('lith4', 'Lithology:', 'Choose lithology'))
                             ),
                             fluidRow(
                               column(width = 6,
                                      selectInput('BIGDATA4', 'Data type:', 'Choose data type')),
                               column(width = 6,
                                      selectInput('data_obs4', 'Measurement:', 'Choose data'))
                             ),
                             fluidRow(class = "d-flex align-items-center",
                                      column(width = 6,
                                             plotOutput("graph4")
                                      ),
                                      column(width = 6,
                                             verbatimTextOutput("min4"),
                                             verbatimTextOutput("max4"),
                                             verbatimTextOutput("n4"),
                                             verbatimTextOutput("mean4"),
                                             verbatimTextOutput("stddev4"))
                             ),
                             card_footer(
                               textOutput("quickcombo4")
                             )
                           ))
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
                  tags$style(HTML("#graph2 { background-color: #EAE3D2; }
                                  .selectize-input, .selectize-dropdown { 
                                    font-size: 70% !important; 
                                  }
                                  .control-label { 
                                    font-size: 90% !important; }"))
                )
                
  )
################################################################################

#####################--SERVER FUNCTIONS-########################################
server <- function(input, output, session) {

  #######------CARD 1---------##################################################
  #central memory bank for all 4 user choices
  saved_state <- reactiveValues(
    catdata1  = NULL,
    datatype1 = NULL,
    obs1   = NULL,
    lithpick1   = NULL,
  )
  
  #rack choices as the user clicks them
  observeEvent(input$data_cat1, {if(!is.null(input$data_cat1) && input$data_cat1 != "") saved_state$catdata1 <- input$data_cat1})
  observeEvent(input$BIGDATA1, { if(!is.null(input$BIGDATA1) && input$BIGDATA1 != "") saved_state$datatype1 <- input$BIGDATA1 })
  observeEvent(input$data_obs1, { if(!is.null(input$data_obs1) && input$data_obs1 != "") saved_state$obs1 <- input$data_obs1 })
  observeEvent(input$lith1, { if(!is.null(input$lith1) && input$lith1 != "") saved_state$lithpick1 <- input$lith1 })
  
  ##################################--Cascade of user choices and updates
  
  #Data Type depends on Data Category
  observeEvent(input$data_cat1, {
    req(input$data_cat1)
    valid_data_types <- unique(basic_stats$full_data_type[basic_stats$data_category == input$data_cat1])
    next_pick <- if(saved_state$datatype1 %in% valid_data_types) saved_state$datatype1 else NULL
    
    updateSelectInput(session, "BIGDATA1", choices = valid_data_types, selected = next_pick)
  })
  
  #Observable depends on Data Category + Data Type
  observeEvent(c(input$data_cat1, input$BIGDATA1), {
    req(input$data_cat1, input$BIGDATA1)
    valid_observables <- unique(basic_stats$full_observable_name[basic_stats$data_category == input$data_cat1 & basic_stats$full_data_type == input$BIGDATA1])
    next_pick <- if(saved_state$obs1 %in% valid_observables) saved_state$obs1 else NULL
    
    updateSelectInput(session, "data_obs1", choices = valid_observables, selected = next_pick)
  })
  
  #Lithology depends on Data Category + Data Type + Observable
  observeEvent(c(input$data_cat1, input$BIGDATA1, input$data_obs1), {
    req(input$data_cat1, input$BIGDATA1, input$data_obs1)
    valid_liths <- unique(basic_stats$Principal[
      basic_stats$data_category == input$data_cat1 & 
        basic_stats$full_data_type == input$BIGDATA1 & 
        basic_stats$full_observable_name == input$data_obs1
    ])
    valid_liths <- sort(valid_liths)
    next_pick <- if(saved_state$lithpick1 %in% valid_liths) saved_state$lithpick1 else "all lithologies"
    
    updateSelectInput(session, "lith1", choices = valid_liths, selected = next_pick)
  })
  
  selected_hist1 <- reactive({
    df <- subset(hist_tables, full_data_type == input$BIGDATA1)
    df2 <- subset(df, full_observable_name == input$data_obs1)
    df3 <- subset(df2, Principal == input$lith1)
  })
  
  xaxis_label1 <- reactive({
    current_obs <- selected_hist1()$data_observable
    nice_label <- basic_stats$unit[match(current_obs, basic_stats$data_observable)]
    nice_label_short <- nice_label[1]
  })
  
  output$graph1 <- renderPlot({
    req(input$data_cat1, input$BIGDATA1, input$data_obs1, input$lith1)
    ggplot() +
      geom_rect(data = selected_hist1(),
                aes(xmin = left_edge, xmax = right_edge,
                    ymin = 0, ymax = counts), color = "gray80", fill = "#482878") +
      labs(y = "count", x = xaxis_label1()) +
      annotate("segment", x = selected_stats1()$mean, xend = selected_stats1()$mean, y = 0, yend = Inf,
               color = "red", linetype = "dashed", linewidth = 1) +
      coord_cartesian(expand = FALSE) +
      theme_classic() +
      theme(axis.title = element_text(size = 16),
            axis.text = element_text(size = 14),
            aspect.ratio = 1,
            panel.background = element_rect(fill = "#EAE3D2"),
            plot.background = element_rect(fill = "#EAE3D2"),
            plot.margin = margin(t = 20, r = 30, b = 10, l = 10, unit = "pt"))
  }, bg = "transparent")
  
  selected_stats1 <- reactive({
    df <- subset(basic_stats, full_data_type == input$BIGDATA1)
    df2 <- subset(df, full_observable_name == input$data_obs1)
    df3 <- subset(df2, Principal == input$lith1)
  })
  
  output$min1 <- renderPrint({
    cat("minimum:", selected_stats1()$min, "", xaxis_label1())
  })
  
  output$max1 <- renderPrint({
    cat("maximum:", selected_stats1()$max, "", xaxis_label1())
  })
  
  output$mean1 <- renderPrint({
    cat("mean:", round(selected_stats1()$mean,2), "", xaxis_label1())
  })
  
  output$stddev1 <- renderPrint({
    cat("standard deviation:", round(selected_stats1()$std_dev,2), "", xaxis_label1())
  })
  
  output$n1 <- renderPrint({
    cat("n:", selected_stats1()$n)
  })
  
  output$quickcombo1 <- renderText({
    req(input$data_cat1, input$BIGDATA1, input$data_obs1, input$lith1)
    definition <- with(basic_stats, definition[full_observable_name == input$data_obs1])
    paste(input$data_obs1, ": ", definition[1])
  })
  
  
#######------CARD 2---------##################################################
  #central memory bank for all 4 user choices
  saved_state <- reactiveValues(
    catdata2  = NULL,
    datatype2 = NULL,
    obs2   = NULL,
    lithpick2   = NULL,
  )
  
  #track choices as the user clicks them
  observeEvent(input$data_cat2, {if(!is.null(input$data_cat2) && input$data_cat2 != "") saved_state$catdata2 <- input$data_cat2})
  observeEvent(input$BIGDATA2, { if(!is.null(input$BIGDATA2) && input$BIGDATA2 != "") saved_state$datatype2 <- input$BIGDATA2 })
  observeEvent(input$data_obs2, { if(!is.null(input$data_obs2) && input$data_obs2 != "") saved_state$obs2 <- input$data_obs2 })
  observeEvent(input$lith2, { if(!is.null(input$lith2) && input$lith2 != "") saved_state$lithpick2 <- input$lith2 })
  
  ##################################--Cascade of user choices and updates
  
  #Data Type depends on Data Category
  observeEvent(input$data_cat2, {
    req(input$data_cat2)
    valid_data_types <- unique(basic_stats$full_data_type[basic_stats$data_category == input$data_cat2])
    next_pick <- if(saved_state$datatype2 %in% valid_data_types) saved_state$datatype2 else NULL
    
    updateSelectInput(session, "BIGDATA2", choices = valid_data_types, selected = next_pick)
  })
  
  #Observable depends on Data Category + Data Type
  observeEvent(c(input$data_cat2, input$BIGDATA2), {
    req(input$data_cat2, input$BIGDATA2)
    valid_observables <- unique(basic_stats$full_observable_name[basic_stats$data_category == input$data_cat2 & basic_stats$full_data_type == input$BIGDATA2])
    next_pick <- if(saved_state$obs2 %in% valid_observables) saved_state$obs2 else NULL
    
    updateSelectInput(session, "data_obs2", choices = valid_observables, selected = next_pick)
  })
  
  #Lithology depends on Data Category + Data Type + Observable
  observeEvent(c(input$data_cat2, input$BIGDATA2, input$data_obs2), {
    req(input$data_cat2, input$BIGDATA2, input$data_obs2)
    valid_liths <- unique(basic_stats$Principal[
      basic_stats$data_category == input$data_cat2 & 
        basic_stats$full_data_type == input$BIGDATA2 & 
        basic_stats$full_observable_name == input$data_obs2
    ])
    valid_liths <- sort(valid_liths)
    next_pick <- if(saved_state$lithpick2 %in% valid_liths) saved_state$lithpick2 else "all lithologies"
    
    updateSelectInput(session, "lith2", choices = valid_liths, selected = next_pick)
  })
  
  selected_hist2 <- reactive({
    df <- subset(hist_tables, full_data_type == input$BIGDATA2)
    df2 <- subset(df, full_observable_name == input$data_obs2)
    df3 <- subset(df2, Principal == input$lith2)
  })

  xaxis_label2 <- reactive({
    current_obs <- selected_hist2()$data_observable
    nice_label <- basic_stats$unit[match(current_obs, basic_stats$data_observable)]
    nice_label_short <- nice_label[1]
  })
  
  output$graph2 <- renderPlot({
    req(input$data_cat2, input$BIGDATA2, input$data_obs2, input$lith2)
    ggplot() +
      geom_rect(data = selected_hist2(),
        aes(xmin = left_edge, xmax = right_edge,
            ymin = 0, ymax = counts), color = "gray80", fill = "#31688e") +
      labs(y = "count", x = xaxis_label2()) +
      annotate("segment", x = selected_stats2()$mean, xend = selected_stats2()$mean, y = 0, yend = Inf,
               color = "red", linetype = "dashed", linewidth = 1) +
      coord_cartesian(expand = FALSE) +
      theme_classic() +
      theme(axis.title = element_text(size = 16),
            axis.text = element_text(size = 14),
            aspect.ratio = 1,
            panel.background = element_rect(fill = "#EAE3D2"),
            plot.background = element_rect(fill = "#EAE3D2"),
            plot.margin = margin(t = 20, r = 30, b = 10, l = 10, unit = "pt"))
  }, bg = "transparent")

  selected_stats2 <- reactive({
    df <- subset(basic_stats, full_data_type == input$BIGDATA2)
    df2 <- subset(df, full_observable_name == input$data_obs2)
    df3 <- subset(df2, Principal == input$lith2)
  })

  output$min2 <- renderPrint({
    cat("minimum:", selected_stats2()$min, "", xaxis_label2())
  })

  output$max2 <- renderPrint({
    cat("maximum:", selected_stats2()$max, "", xaxis_label2())
  })

  output$mean2 <- renderPrint({
    cat("mean:", round(selected_stats2()$mean,2), "", xaxis_label2())
  })

  output$stddev2 <- renderPrint({
    cat("standard deviation:", round(selected_stats2()$std_dev,2), "", xaxis_label2())
  })

  output$n2 <- renderPrint({
    cat("n:", selected_stats2()$n)
  })
  
  output$quickcombo2 <- renderText({
    req(input$data_cat2, input$BIGDATA2, input$data_obs2, input$lith2)
    definition <- with(basic_stats, definition[full_observable_name == input$data_obs2])
    paste(input$data_obs2, ": ", definition[1])
  })
  
  #######------CARD 3---------##################################################
  #central memory bank for all 4 user choices
  saved_state <- reactiveValues(
    catdata3  = NULL,
    datatype3 = NULL,
    obs3   = NULL,
    lithpick3   = NULL,
  )
  
  #track choices as the user clicks them
  observeEvent(input$data_cat3, {if(!is.null(input$data_cat3) && input$data_cat3 != "") saved_state$catdata3 <- input$data_cat3})
  observeEvent(input$BIGDATA3, { if(!is.null(input$BIGDATA3) && input$BIGDATA3 != "") saved_state$datatype3 <- input$BIGDATA3 })
  observeEvent(input$data_obs3, { if(!is.null(input$data_obs3) && input$data_obs3 != "") saved_state$obs3 <- input$data_obs3 })
  observeEvent(input$lith3, { if(!is.null(input$lith3) && input$lith3 != "") saved_state$lithpick3 <- input$lith3 })
  
  ##################################--Cascade of user choices and updates
  
  #Data Type depends on Data Category
  observeEvent(input$data_cat3, {
    req(input$data_cat3)
    valid_data_types <- unique(basic_stats$full_data_type[basic_stats$data_category == input$data_cat3])
    next_pick <- if(saved_state$datatype3 %in% valid_data_types) saved_state$datatype3 else NULL
    
    updateSelectInput(session, "BIGDATA3", choices = valid_data_types, selected = next_pick)
  })
  
  #Observable depends on Data Category + Data Type
  observeEvent(c(input$data_cat3, input$BIGDATA3), {
    req(input$data_cat3, input$BIGDATA3)
    valid_observables <- unique(basic_stats$full_observable_name[basic_stats$data_category == input$data_cat3 & basic_stats$full_data_type == input$BIGDATA3])
    next_pick <- if(saved_state$obs3 %in% valid_observables) saved_state$obs3 else NULL
    
    updateSelectInput(session, "data_obs3", choices = valid_observables, selected = next_pick)
  })
  
  #Lithology depends on Data Category + Data Type + Observable
  observeEvent(c(input$data_cat3, input$BIGDATA3, input$data_obs3), {
    req(input$data_cat3, input$BIGDATA3, input$data_obs3)
    valid_liths <- unique(basic_stats$Principal[
      basic_stats$data_category == input$data_cat3 & 
        basic_stats$full_data_type == input$BIGDATA3 & 
        basic_stats$full_observable_name == input$data_obs3
    ])
    valid_liths <- sort(valid_liths)
    next_pick <- if(saved_state$lithpick3 %in% valid_liths) saved_state$lithpick3 else "all lithologies"
    
    updateSelectInput(session, "lith3", choices = valid_liths, selected = next_pick)
  })
  
  selected_hist3 <- reactive({
    df <- subset(hist_tables, full_data_type == input$BIGDATA3)
    df2 <- subset(df, full_observable_name == input$data_obs3)
    df3 <- subset(df2, Principal == input$lith3)
  })
  
  xaxis_label3 <- reactive({
    current_obs <- selected_hist3()$data_observable
    nice_label <- basic_stats$unit[match(current_obs, basic_stats$data_observable)]
    nice_label_short <- nice_label[1]
  })
  
  output$graph3 <- renderPlot({
    req(input$data_cat3, input$BIGDATA3, input$data_obs3, input$lith3)
    ggplot() +
      geom_rect(data = selected_hist3(),
                aes(xmin = left_edge, xmax = right_edge,
                    ymin = 0, ymax = counts), color = "gray80", fill = "#1f9e89") +
      labs(y = "count", x = xaxis_label3()) +
      annotate("segment", x = selected_stats3()$mean, xend = selected_stats3()$mean, y = 0, yend = Inf,
               color = "red", linetype = "dashed", linewidth = 1) +
      coord_cartesian(expand = FALSE) +
      theme_classic() +
      theme(axis.title = element_text(size = 16),
            axis.text = element_text(size = 14),
            aspect.ratio = 1,
            panel.background = element_rect(fill = "#EAE3D2"),
            plot.background = element_rect(fill = "#EAE3D2"),
            plot.margin = margin(t = 20, r = 30, b = 10, l = 10, unit = "pt"))
  }, bg = "transparent")
  
  selected_stats3 <- reactive({
    df <- subset(basic_stats, full_data_type == input$BIGDATA3)
    df2 <- subset(df, full_observable_name == input$data_obs3)
    df3 <- subset(df2, Principal == input$lith3)
  })
  
  output$min3 <- renderPrint({
    cat("minimum:", selected_stats3()$min, "", xaxis_label3())
  })
  
  output$max3 <- renderPrint({
    cat("maximum:", selected_stats3()$max, "", xaxis_label3())
  })
  
  output$mean3 <- renderPrint({
    cat("mean:", round(selected_stats3()$mean,2), "", xaxis_label3())
  })
  
  output$stddev3 <- renderPrint({
    cat("standard deviation:", round(selected_stats3()$std_dev,2), "", xaxis_label3())
  })
  
  output$n3 <- renderPrint({
    cat("n:", selected_stats3()$n)
  })
  
  output$quickcombo3 <- renderText({
    req(input$data_cat3, input$BIGDATA3, input$data_obs3, input$lith3)
    definition <- with(basic_stats, definition[full_observable_name == input$data_obs3])
    paste(input$data_obs3, ": ", definition[1])
  })
  
  #######------CARD 4---------##################################################
  #central memory bank for all 4 user choices
  saved_state <- reactiveValues(
    catdata4  = NULL,
    datatype4 = NULL,
    obs4   = NULL,
    lithpick4   = NULL,
  )
  
  #track choices as the user clicks them
  observeEvent(input$data_cat4, {if(!is.null(input$data_cat4) && input$data_cat4 != "") saved_state$catdata4 <- input$data_cat4})
  observeEvent(input$BIGDATA4, { if(!is.null(input$BIGDATA4) && input$BIGDATA4 != "") saved_state$datatype4 <- input$BIGDATA4 })
  observeEvent(input$data_obs4, { if(!is.null(input$data_obs4) && input$data_obs4 != "") saved_state$obs4 <- input$data_obs4 })
  observeEvent(input$lith4, { if(!is.null(input$lith4) && input$lith4 != "") saved_state$lithpick4 <- input$lith4 })
  
  ##################################--Cascade of user choices and updates
  
  # Data Type depends on Data Category
  observeEvent(input$data_cat4, {
    req(input$data_cat4)
    valid_data_types <- unique(basic_stats$full_data_type[basic_stats$data_category == input$data_cat4])
    next_pick <- if(saved_state$datatype4 %in% valid_data_types) saved_state$datatype4 else NULL
    
    updateSelectInput(session, "BIGDATA4", choices = valid_data_types, selected = next_pick)
  })
  
  #Observable depends on Data Category + Data Type
  observeEvent(c(input$data_cat4, input$BIGDATA4), {
    req(input$data_cat4, input$BIGDATA4)
    valid_observables <- unique(basic_stats$full_observable_name[basic_stats$data_category == input$data_cat4 & basic_stats$full_data_type == input$BIGDATA4])
    next_pick <- if(saved_state$obs4 %in% valid_observables) saved_state$obs4 else NULL
    
    updateSelectInput(session, "data_obs4", choices = valid_observables, selected = next_pick)
  })
  
  #Lithology depends on Data Category + Data Type + Observable
  observeEvent(c(input$data_cat4, input$BIGDATA4, input$data_obs4), {
    req(input$data_cat4, input$BIGDATA4, input$data_obs4)
    valid_liths <- unique(basic_stats$Principal[
      basic_stats$data_category == input$data_cat4 & 
        basic_stats$full_data_type == input$BIGDATA4 & 
        basic_stats$full_observable_name == input$data_obs4
    ])
    valid_liths <- sort(valid_liths)
    next_pick <- if(saved_state$lithpick4 %in% valid_liths) saved_state$lithpick4 else "all lithologies"
    
    updateSelectInput(session, "lith4", choices = valid_liths, selected = next_pick)
  })
  
  selected_hist4 <- reactive({
    df <- subset(hist_tables, full_data_type == input$BIGDATA4)
    df2 <- subset(df, full_observable_name == input$data_obs4)
    df3 <- subset(df2, Principal == input$lith4)
  })
  
  xaxis_label4 <- reactive({
    current_obs <- selected_hist4()$data_observable
    nice_label <- basic_stats$unit[match(current_obs, basic_stats$data_observable)]
    nice_label_short <- nice_label[1]
  })
  
  output$graph4 <- renderPlot({
    req(input$data_cat4, input$BIGDATA4, input$data_obs4, input$lith4)
    ggplot() +
      geom_rect(data = selected_hist4(),
                aes(xmin = left_edge, xmax = right_edge,
                    ymin = 0, ymax = counts), color = "gray80", fill = "#40bd72") +
      labs(y = "count", x = xaxis_label4()) +
      annotate("segment", x = selected_stats4()$mean, xend = selected_stats4()$mean, y = 0, yend = Inf,
               color = "red", linetype = "dashed", linewidth = 1) +
      coord_cartesian(expand = FALSE) +
      theme_classic() +
      theme(axis.title = element_text(size = 16),
            axis.text = element_text(size = 14),
            aspect.ratio = 1,
            panel.background = element_rect(fill = "#EAE3D2"),
            plot.background = element_rect(fill = "#EAE3D2"),
            plot.margin = margin(t = 20, r = 30, b = 10, l = 10, unit = "pt"))
  }, bg = "transparent")
  
  selected_stats4 <- reactive({
    df <- subset(basic_stats, full_data_type == input$BIGDATA4)
    df2 <- subset(df, full_observable_name == input$data_obs4)
    df3 <- subset(df2, Principal == input$lith4)
  })
  
  output$min4 <- renderPrint({
    cat("minimum:", selected_stats4()$min, "", xaxis_label4())
  })
  
  output$max4 <- renderPrint({
    cat("maximum:", selected_stats4()$max, "", xaxis_label4())
  })
  
  output$mean4 <- renderPrint({
    cat("mean:", round(selected_stats4()$mean,2), "", xaxis_label4())
  })
  
  output$stddev4 <- renderPrint({
    cat("standard deviation:", round(selected_stats4()$std_dev,2), "", xaxis_label4())
  })
  
  output$n4 <- renderPrint({
    cat("n:", selected_stats4()$n)
  })
  
  output$quickcombo4 <- renderText({
    req(input$data_cat4, input$BIGDATA4, input$data_obs4, input$lith4)
    definition <- with(basic_stats, definition[full_observable_name == input$data_obs4])
    paste(input$data_obs4, ": ", definition[1])
  })
  
}

# Run the application 
shinyApp(ui = ui, server = server)
