#DSDP, ODP, IODP Expedition Map
#started: 1 December 2021
#updated: 1 December 2026
#Laurel Childress; childress@tamu.edu

###############################################################################
# A very basic map leaflet of scientific ocean drilling expedition holes.

# This application provides a visualization of all ocean drilling
#...sites for DSDP, ODP, and IODP. The map is interactive and holes can be
#...clicked on to learn further information. The map is subsetted by drilling
#...program, expedition, water depth, and seafloor penetration. A table and several
#...graphs are provided at the bottom for additional reference.
###############################################################################

#######################--PACKAGES--#############################################
if(!require(rmarkdown)){ #check if the package is installed and sourced
  install.packages("rmarkdown") #if not, install the package
  library(rmarkdown) #and source the package 
}

if(!require(ggplot2)){ #check if the package is installed and sourced
  install.packages("ggplot2") #if not, install the package
  library(ggplot2) #and source the package 
}

if(!require(tidyr)){ #check if the package is installed and sourced
  install.packages("tidyr") #if not, install the package
  library(tidyr) #and source the package 
}

if(!require(leaflet)){ #check if the package is installed and sourced
  install.packages("leaflet") #if not, install the package
  library(leaflet) #and source the package 
}

if(!require(DT)){ #check if the package is installed and sourced
  install.packages("DT") #if not, install the package
  library(DT) #and source the package 
}

if(!require(shiny)){ #check if the package is installed and sourced
  install.packages("shiny") #if not, install the package
  library(shiny) #and source the package
}

if(!require(shinyjs)){ #check if the package is installed and sourced
  install.packages("shinyjs") #if not, install the package
  library(shinyjs) #and source the package
}

if(!require(shinyWidgets)){ #check if the package is installed and sourced
  install.packages("shinyWidgets") #if not, install the package
  library(shinyWidgets) #and source the package
}

if(!require(shinydashboard)){ #check if the package is installed and sourced
  install.packages("shinydashboard") #if not, install the package
  library(shinydashboard) #and source the package
}

if(!require(shinydashboardPlus)){ #check if the package is installed and sourced
  install.packages("shinydashboardPlus") #if not, install the package
  library(shinydashboardPlus) #and source the package
}
################################################################################

####################--IMPORT DATA--#############################################
exp_coords <- read.csv("DSDP_ODP_IODP_coords_LIMS.csv") #import main data
exp_coords$program <- factor(exp_coords$program,
                                levels = c("DSDP", "ODP", "IODP"),
                                ordered = TRUE)
################################################################################

#############--ORDER SETTING FOR EXPEDITIONS, REPOS, LITHO######################
all_exp <- c("1","2","3","4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210", "301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "314", "315", "316", "319", "320T", "320", "321", "322", "313", "323", "324", "317", "318", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "339", "340T", "340", "342", "337", "344", "345", "338", "341S", "341", "343", "343T", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356",  "357", "359", "360", "361", "365", "362T", "364", "362", "370", "363", "366", "367", "368", "371", "369", "380", "372", "381", "374", "375", "376", "358", "368X", "379", "382", "383",  "379T", "385", "378", "384", "386", "390C", "395E", "395C", "396", "391","392", "390", "393", "397T", "397", "398", "399", "395", "389", "400", "401", "402", "403", "405")
DSDP_only <- c("1","2","3","4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96")
ODP <- c("100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "210")
IODP <- c("301", "302", "303", "304", "305", "306", "307", "308", "309", "310", "311", "312", "314", "315", "316", "319", "320T", "320", "321", "322", "313", "323", "324", "317", "318", "325", "326", "327", "328", "329", "330", "331", "332", "333", "334", "335", "336", "339", "340T", "340", "342", "337", "344", "345", "338", "341S", "341", "343", "343T", "346", "347", "348", "349", "350", "351", "352", "353", "354", "355", "356", "357", "359", "360", "361", "365", "362T", "364", "362", "370", "363", "366", "367", "368", "371", "369", "380", "372", "381", "374", "375", "376", "358", "368X", "379", "382", "383", "379T", "385", "378", "384", "386", "390C", "395E", "395C", "396", "391","392", "390", "393", "397T", "397","398","399","395", "389", "400", "401", "402", "403", "405")

repositories <- c("BCR", "GCR", "KCC")
litho_types <- c("sediment", "sediment and hard rock", "sediment and hard rock with basement tag", "hard rock", "no recovery")
################################################################################

#################-PALETTES FOR MAPS AND GRAPHS--################################
coretype_colors <- c("APC" = "mediumturquoise", "HLAPC" = "royalblue4", "XCB" = "palevioletred3", "RCB" = "orange")
programs <- c("DSDP", "ODP", "IODP")
#program colors
pal <- colorFactor(
  palette = c('yellow', 'red', 'purple'),
  domain = exp_coords$program
)
################################################################################

################--FILTERS FOR USER INPUT--######################################
filter_spec <- list(
  f_program  = list(col = "program",  type = "picker",  label = tagList('Program:', 
                  actionLink(
                    inputId = "info_programs",
                    label = NULL,
                    icon = icon("circle-info"),
                    style = "color: #6c757d; font-size: 0.85em; text-decoration: none;"
                  )),  allowed = c("DSDP", "ODP", "IODP")),
  f_Exp = list(col = "Exp", type = "picker",  label = "Expedition:", allowed = all_exp, live_search = TRUE),
  f_repository = list(col = "repository", type = "picker",  label = tagList('Repository:',
                    actionLink(
                      inputId = "info_repos",
                      label = NULL,
                      icon = icon("circle-info"),
                      style = "color: #6c757d; font-size: 0.85em; text-decoration: none;"
                    )),  allowed = c("BCR", "GCR", "KCC")),
  f_Lith.Concatenate = list(col = "Lith.Concatenate", type = "picker",  label = tagList('Lithology Type:',
                    actionLink(
                      inputId = "info_litho",
                      label = NULL,
                      icon = icon("circle-info"),
                      style = "color: #6c757d; font-size: 0.85em; text-decoration: none;"
                    )), allowed = NULL),
  f_water_min  = list(col = "Water.depth..m.", type = "num_min", label = "Water Depth Min:", default = 0),
  f_water_max  = list(col = "Water.depth..m.", type = "num_max", label = "Water Depth Max:", 
                      default = max(exp_coords$Water.depth..m., na.rm = TRUE)),
  f_pen_min  = list(col = "Penetration.DSF..m.", type = "num_min", label = "Penetration Min:", default = 0),
  f_pen_max  = list(col = "Penetration.DSF..m.", type = "num_max", label = "Penetration Max:", 
                      default = max(exp_coords$Penetration.DSF..m., na.rm = TRUE)),
  f_text = list(col = "Site", type = "text", label = "Single Site Search", placeholder = "e.g. 395, U395, U1417...")
)
################################################################################

###################--INITIAL SELECTED VALUES--##################################
init_choices <- lapply(filter_spec, function(s) {
  if (s$type != "picker") return(NULL)
  vals <- as.character(unique(exp_coords[[s$col]]))
  if (!is.null(s$allowed)) {
    intersect(as.character(s$allowed), vals)
  } else {
    sort(vals)
  }
})
################################################################################

###################--GRAPH DOWNLOAD SETUP--#####################################
plotOutputWithDownload <- function(outputId, filename = paste0(outputId, ".png"), ...) {
  div(
    style = "position: relative; display: inline-block; width: 100%; padding-top: 12px;",
    plotOutput(outputId, ...),
    tags$button(
      icon("download"),
      title = "Download plot",
      #Small floating button in the top-right corner
      style = "position: absolute; top: 10px; right: 10px; z-index: 10; 
               background: rgba(255, 255, 255, 0.85); border: 1px solid #ccc; 
               border-radius: 4px; padding: 4px 8px; cursor: pointer;",
      #JavaScript: Find the <img> inside this plotOutput and download its data URL
      onclick = sprintf(
        "var img = document.querySelector('#%s img');
         if (img) {
           var a = document.createElement('a');
           a.href = img.src;
           a.download = '%s';
           a.click();
         }",
        outputId, filename
      )))
  }
################################################################################

####################--USER INTERFACE--##########################################
ui <- dashboardPage(
  title = "Scientific Ocean Drilling Map", #website title
  header = dashboardHeader(title = "Scientific Ocean Drilling Map"),
  sidebar = dashboardSidebar(width = "0px"),
  body = dashboardBody(
    tags$head( #allow inputs to be moved to right of the map
      tags$style(HTML(" 
      .equal-height-row {
        display: flex;
        flex-wrap: wrap;
      }
      .equal-height-row > [class*='col-'] {
        display: flex;
        flex-direction: column;
      }
      .equal-height-row .leaflet-container {
        flex: 1;
        min-height: 300px; /* Fallback if right column is short or stacked on mobile */
      }
    "))
    ),
    fluidRow(
      class = "equal-height-row",
      column(width = 10, #map
          leafletOutput("mymap", height = "100%")
      ),
      column(width = 2, #user inputs
             lapply(names(filter_spec), function(id) {
               s <- filter_spec[[id]]
               switch(s$type,
                      picker  = pickerInput(
                        inputId  = id,
                        label    = s$label,
                        choices  = init_choices[[id]],
                        selected = init_choices[[id]],
                        multiple = TRUE,
                        options  = pickerOptions(
                          actionsBox = TRUE,
                          liveSearch = isTRUE(s$live_search))
                      ),
                      num_min = numericInput(id, s$label, value = s$default),
                      num_max = numericInput(id, s$label, value = s$default),
                      text = textInput(id, s$label, value = "", placeholder = if (is.null(s$placeholder)) "" else s$placeholder))
             }), 
             fluidRow( #reset button; simple page refresh
               column(width = 8,
                      actionButton(
                        inputId = "reset_btn",
                        label = "Start Over",
                        icon = icon("rotate-left"),
                        onclick = "location.reload();",
                        style = "margin: 15px; padding: 10px 25px;")),
               column(width = 4)
             ),
             br(), br(),
             ) #end of column with pickers
    ), #end of row with map and pickers
    tags$head( #put the download button for the table in the upper right corner
      tags$style(HTML("
      div.dt-buttons {
        float: right !important;
        margin-left: 10px;
      }
    "))),
      fluidRow(
        box(width = 12,
          DT::dataTableOutput("SiteHoleTable"))),
    br(),
    fluidRow(
      box(width = 3,
          plotOutputWithDownload("plot_H2Odist", "water_depth_distribution.png")
      ),
      box(width = 3,
          plotOutputWithDownload("plot_Pendist", "seafloor_penetration_distribution.png")
      ),
      box(width = 3,
          plotOutputWithDownload("plot_TotalCoredist", "coring_types.png")
      ),
      box(width = 3,
          plotOutputWithDownload("plot_RecoveryPctdist", "recovery_distribution.png")
      )
    ),
    br(),
    "Data is derived from LORE: ",
    tags$a(href="https://web.iodp.tamu.edu/LORE/", 
           "https://web.iodp.tamu.edu/LORE/",
           target="_blank"), #app link
    br(),
    "Water depth data for Leg/Exp 1 to 312 is derived from JANUS: ",
    tags$a(href="https://web.iodp.tamu.edu/janusweb/coring_summaries/sitesumm.shtml", 
           "JANUS Data",
           target="_blank"), #app link
    br(),
    "*Cores may be temporarily housed in other repositories. Always check with the repository curator for the most up-to-date information.",
    br(),
    tags$i("These are not official GCR/IODP-JRSO applications and functionality is 
           not guaranteed. User assumes all risk."), #italic disclaimer
    br(),
    tags$i("Questions, comments, concerns, compliments: shinylaurelwebmaster@gmail.com"),
    br(),
    tags$i("This app can be cited by",
           a("https://doi.org/10.5281/zenodo.10498831", 
             href = "https://doi.org/10.5281/zenodo.10498831")),
    br(),
    tags$head(tags$style(HTML('
        /* logo */
        .skin-blue .main-header .logo {
                              background-color: #f4b943;width: 400px;
                              }

        /* logo when hovered */
        .skin-blue .main-header .logo:hover {
                              background-color: #f4b943;
                              }

        /* navbar (rest of the header) */
        .skin-blue .main-header .navbar {
                              background-color: #f4b943;margin-left: 400px;
                              }
        /* main sidebar */
        .skin-blue .main-sidebar {
                              background-color: #325669;
                              }
         .box-header{ display: none}
                           '))),
    tags$script("document.getElementsByClassName('sidebar-toggle')[0].style.visibility = 'hidden';")
  )
)
################################################################################

#####################--SERVER FUNCTIONS-########################################
server <- function(input, output, session) {
  
  #################--MANAGE USER INPUT--########################################
  n_rows <- nrow(exp_coords)
  
  user_sel    <- list2env(lapply(init_choices, as.character), parent = emptyenv())
  last_pushed <- list2env(lapply(init_choices, as.character), parent = emptyenv())
  
  raw_inputs <- reactive({
    lapply(setNames(names(filter_spec), names(filter_spec)), function(id) input[[id]])
  }) %>% debounce(150)
  
  intent_masks <- reactive({
    vals <- raw_inputs()
    picker_ids <- names(Filter(function(x) x$type == "picker", filter_spec))
    
    # Record explicit user changes into plain environment
    for (id in picker_ids) {
      curr <- as.character(vals[[id]])
      if (!setequal(curr, last_pushed[[id]])) {
        user_sel[[id]]    <- curr
        last_pushed[[id]] <- curr
      }
    }
    
    lapply(setNames(names(filter_spec), names(filter_spec)), function(id) {
      s <- filter_spec[[id]]
      col_vec <- exp_coords[[s$col]]
      
      if (s$type == "text") {
        v <- vals[[id]]
        if (is.null(v) || !nzchar(trimws(v))) rep(TRUE, n_rows)
        else !is.na(col_vec) & tolower(trimws(as.character(col_vec))) == tolower(trimws(v))
      } else if (s$type == "picker") {
        u <- user_sel[[id]]
        if (length(u) == 0L) rep(TRUE, n_rows) else as.character(col_vec) %in% u
      } else if (s$type == "num_min") {
        v <- vals[[id]]
        if (is.null(v) || is.na(v)) rep(TRUE, n_rows) else col_vec >= v
      } else if (s$type == "num_max") {
        v <- vals[[id]]
        if (is.null(v) || is.na(v)) rep(TRUE, n_rows) else col_vec <= v
      }
    })
  })
  
  observeEvent(intent_masks(), {
    masks <- intent_masks()
    picker_ids <- names(Filter(function(x) x$type == "picker", filter_spec))
    
    for (id in picker_ids) {
      s <- filter_spec[[id]]
      other_masks <- masks[setdiff(names(masks), id)]
      idx <- if (length(other_masks) > 0L) Reduce(`&`, other_masks) else rep(TRUE, n_rows)
      
      valid      <- as.character(unique(exp_coords[[s$col]][idx]))
      target_sel <- intersect(user_sel[[id]], valid)
      curr_ui    <- as.character(isolate(input[[id]]))
      
      if (!setequal(curr_ui, target_sel)) {
        last_pushed[[id]] <- target_sel
        updatePickerInput(
          session  = session,
          inputId  = id,
          selected = target_sel
        )
      }
    }
  }, ignoreInit = TRUE)
  
  chosen_progs <- reactive({
    vals <- raw_inputs()
    picker_ids <- names(Filter(function(x) x$type == "picker", filter_spec))
    
    any_empty <- any(vapply(picker_ids, function(id) length(vals[[id]]) == 0L, logical(1)))
    if (any_empty) return(exp_coords[0, , drop = FALSE])
    
    masks <- intent_masks()
    idx <- Reduce(`&`, masks)
    exp_coords[idx, , drop = FALSE]
  })
  ##############################################################################
  
 #############--MAP, TABLE, AND GRAPH CONTENT--#################################

  #########---Output Map---#####################################################
  output$mymap <- renderLeaflet({
    #browser()
    leaflet(chosen_progs()) %>%
      addTiles() %>% #related to our background, can allow us to label
      addCircles(lng = ~Longitude_DD, lat = ~Latitude_DD, #add our exp points
                 popup = paste("Expedition:", chosen_progs()$Exp, "<br>",
                               "Site:", chosen_progs()$Site, "<br>",
                               "Hole:", chosen_progs()$Hole, "<br>",
                               "Total cores:", chosen_progs()$Total.cores..no..,  "<br>",
                               "Reports (Original): ", chosen_progs()$Pubs.Link.Original_HREF, "<br>",
                                "Reports (Zenodo): ", chosen_progs()$Pubs.Link.Zenodo_HREF),
                 weight = 15, radius = 30, #size of the circles
                 color = ~pal(program)) %>% #color of the circles
      addLegend("bottomright", pal = pal, values = ~program,
                title = "Program",
                opacity = 1) %>%
      setView( lng = 0, lat = 0, zoom = 2.5 ) %>% #set the initial view
      addMeasure(
        position = "topright",
        primaryLengthUnit = "kilometers",
        #secondaryLengthUnit = "kilometers",
        primaryAreaUnit = "sqmeters",
        activeColor = "#96F720",
        completedColor = "#fc0fc0"
      ) %>% #add measurement
      addProviderTiles("Esri.WorldImagery") #nice looking background
  })

  #########---Output Table---###################################################  
  output$SiteHoleTable <- DT::renderDataTable({
    pretty_table <- chosen_progs()
    pretty_table <- pretty_table[,c(1:22,25:27, 30, 34, 35)]
    pretty_table <- pretty_table[order(factor(pretty_table$Exp, levels=unique(all_exp)), pretty_table$Site, pretty_table$Hole),]
    round(pretty_table$Latitude_DD, digits = 4)
    round(pretty_table$Longitude_DD, digits = 4)
    names(pretty_table)[4] <- "Latitude"
    names(pretty_table)[5] <- "Longitude"
    names(pretty_table)[6] <- "Water depth (m)"
    names(pretty_table)[7] <- "Penetration (DSF m)"
    names(pretty_table)[8] <- "Cored interval (m)"
    names(pretty_table)[9] <- "Recovered length (m)"
    names(pretty_table)[10] <- "Recovery (%)"
    names(pretty_table)[11] <- "Drilled interval (m)"
    names(pretty_table)[12] <- "Drilled interval (no.)"
    names(pretty_table)[13] <- "Total cores"
    names(pretty_table)[14] <- "APC cores"
    names(pretty_table)[15] <- "HLAPC cores"
    names(pretty_table)[16] <- "XCB cores"
    names(pretty_table)[17] <- "RCB cores"
    names(pretty_table)[18] <- "Other cores"
    names(pretty_table)[19] <- "Date started (UTC)"
    names(pretty_table)[20] <- "Date finished (UTC)"
    names(pretty_table)[21] <- "Time on hole (days)"
    names(pretty_table)[22] <- "Comments"
    names(pretty_table)[23] <- "Program"
    names(pretty_table)[24] <- "Repository*"
    names(pretty_table)[25] <- "Vessel"
    names(pretty_table)[26] <- "Lithology Type"
    names(pretty_table)[27] <- "Reports Link (Original)"
    names(pretty_table)[28] <- "Reports Link (Zenodo)"
    DT::datatable(pretty_table, escape = FALSE, 
                  extensions = "Buttons",
                  options = list(pageLength = 10, scrollX = TRUE,
                                 dom = "Blfrtip",
                                 buttons = list(
                                   list(
                                     extend = "csv",
                                     filename = "selected_sites_ShinyMap", # Sets the downloaded file name
                                     exportOptions = list(
                                       columns = ":visible",
                                       modifier = list(page = "all", search = "applied", order = "applied"),
                                       format = list(
                                         body = JS("function(data, row, column, node) {
                                            var link = $(node).find('a');
                                            return link.length ? link.attr('href') : $(node).text();}")))))), 
                  rownames= FALSE) %>% 
      formatRound(columns = c(4:5), digits = 4)
  }, server = FALSE) #without this, only the first page of the table will download

  #########---Output Graphs---##################################################
  #####---Prep values for pie chart##############
  core_pie <- reactive({
    hm <- subset(chosen_progs(), !is.na(APC.cores..no..) & !is.na(HLAPC.cores..no..) & !is.na(XCB.cores..no..) & !is.na(RCB.cores..no..))
    hm <- as.data.frame(t(colSums(hm[,c(14:17)])))
    hm2 <- gather(hm)
    hm2[,1] <- c("APC", "HLAPC", "XCB","RCB")
    hm2 <- subset(hm2, value > 0)
    hm2$pct <- hm2$value/(sum(hm2$value))*100
    hm2$pct <- round(hm2$pct, digits = 0)
    hm2
  })
  ##################################--Water Depth Plot
  output$plot_H2Odist <- renderPlot({
    validate(
      need(nrow(chosen_progs()) > 0, "No data for this selection.")
    )
    water_plot <- chosen_progs()
    ggplot() +
      geom_histogram(data = water_plot, aes(x = Water.depth..m.), bins = nclass.FD(water_plot$Water.depth..m.), fill = "gold", color = "gray40") +
      labs(x = "Water Depth (m)", subtitle = paste0("Water Depth Distribution, n = ", nrow(water_plot)))
  }, res = 110)
  ###################################--Penetration Plot
  output$plot_Pendist <- renderPlot({
    validate(
      need(nrow(chosen_progs()) > 0, "No data for this selection.")
    )
    pen_plot <- chosen_progs()
    ggplot() +
      geom_histogram(data = pen_plot, aes(x = Penetration.DSF..m.), 
                     bins = nclass.FD(pen_plot$Penetration.DSF..m.), fill = "gold", color = "gray40") +
      labs(x = "Penetration (m)", subtitle = paste0("Seafloor Penetration Distribution, n = ", nrow(pen_plot)))
  }, res = 110)
  ###################################--Coring Type Plot
  
  #####---Prep values for pie chart##############
  core_pie <- reactive({
    hm <- subset(chosen_progs(), !is.na(APC.cores..no..) & !is.na(HLAPC.cores..no..) & !is.na(XCB.cores..no..) & !is.na(RCB.cores..no..))
    hm <- as.data.frame(t(colSums(hm[,c(14:17)])))
    hm2 <- gather(hm)
    hm2[,1] <- c("APC", "HLAPC", "XCB","RCB")
    hm2 <- subset(hm2, value > 0)
    hm2$pct <- hm2$value/(sum(hm2$value))*100
    hm2$pct <- round(hm2$pct, digits = 0)
    hm2
  })
  long_caption <- "Note: Expeditions 341 and 346 used the HLAPC system, however a letter designation did not yet exist for that coring type and are not represented here."
  ###########################
  output$plot_TotalCoredist <- renderPlot({
    validate(
      need(nrow(chosen_progs()) > 0, "No data for this selection.")
    )
    ggplot(core_pie(), aes(x="", y=value, fill=key)) +
      geom_bar(stat="identity", width=1, color="white") +
      coord_polar("y", start=0) +
      theme_void() +
      theme(legend.position="none",
            plot.caption = element_text(size = 14)) +
      scale_fill_manual(values = coretype_colors) +
      geom_label(aes(label = paste0(key,"\n",value,"\n","(",pct,"%)")), position = position_stack(vjust = 0.5), size = 5, alpha = 0.8, color = "white") +
      labs(title = "Coring Types", 
           caption = paste(strwrap(long_caption, width = 60), collapse = "\n"))
  })
  ###################################--Recovery Plot
  recovery_special <- reactive({
    real_recovery <- subset(chosen_progs(), Recovery.... < 120)
  })
  output$plot_RecoveryPctdist <- renderPlot({
    ggplot() +
      geom_histogram(data = recovery_special(), aes(x = Recovery....),
                     binwidth = 2, fill = "gold", color = "gray40") +
      labs(x = "Recovery %", subtitle = paste0("Recovery % Distribution, n = ", sum(!is.na(recovery_special()$Recovery....)))) +
      coord_cartesian(xlim = c(0,120))
  }, res = 110)
  ##############################################################################
  
####################---INFO BUTTONS---##########################################     
  ####################################--SOD Program Phases
  observeEvent(input$info_programs, {
    showModal(modalDialog(
      title = "Scientific Ocean Drilling Program Phases",
      "DSDP = Deep Sea Drilling Project (1966–1983)",tags$br(),
      "ODP = Ocean Drilling Program (1983–2003)",tags$br(),
      "IODP = Integrated Ocean Drilling Program (2003–2013) and International Ocean Discovery Program (2013–2024)",tags$br(),
      tags$br(),
      tags$p(
        "For more details, see the ",
        tags$a(
          href = "https://sod.tamu.edu/history.html",
          "Scientific Ocean Drilling department webpage.",
          target = "_blank",
          rel = "noopener noreferrer"
        )),
      easyClose = TRUE,
      footer = modalButton("Close")
    ))
  })
  
  ####################################--Repositories
  observeEvent(input$info_repos, {
    showModal(modalDialog(
      title = "Scientific Ocean Drilling Repositories",
      "BCR = Bremen Core Repository (University of Bremen, Bremen, Germany)",tags$br(),
      "GCR = Gulf Coast Repository (Texas A&M University, College Station, Texas, USA)",tags$br(),
      "KCC = Kochi Core Center (Kochi University, Kochi, Japan)",tags$br(),
      tags$br(),
      tags$p(
        "For more details, see the ",
        tags$a(
          href = "https://gcr.tamu.edu/curation/repositories.html",
          "Repository Collections page.",
          target = "_blank",
          rel = "noopener noreferrer"
        )),
      easyClose = TRUE,
      footer = modalButton("Close")
    ))
  })
  
  ####################################--Lithology Type
  observeEvent(input$info_litho, {
    showModal(modalDialog(
      title = "Lithology Type",
      tags$p(tags$strong("\"sediment\":"), "this hole contains sediments and sedimentary rocks only"),
      tags$p(tags$strong("\"hard rock\":"), "this hole contains exclusively (or near exclusively) hard rock (igneous/metamorphic). 
             Small amounts of sediment may be present."),
      tags$p(tags$strong("\"sediment and hard rock\":"), "this hole contains a mixture of sedimentary and hard rock 
             (igneous/metamorphic) materials. Volume and quality of hard rock will vary."),
      tags$p(tags$strong("\"basement tag\":"), "this additional notation is provided to indicate that the hard rock 
             in this hole is of limited volume/quality at the bottom of a hole. This material may 
             not be true 'basement'. This material may still be of value in your search, but does 
             not represent the most continuous or quality hard rock material."),
      tags$p(tags$strong("\"no recovery\":"), "no core recovered during this leg/expedition and site."),
      tags$br(),tags$br(),
      tags$p("These filters are intended as a helpful tool only. In some instances the authors have 
             made a judgement call on how to classify a hole (e.g. - \"sediments\" when a single 
             basalt pebble was identified; or \"hard rock\" when a single partial mudline sediment 
             core is recovered followed by a drill down to exclusively hard rock material)."),
      easyClose = TRUE,
      footer = modalButton("Close")
    ))
  })
  ##############################################################################
}

shinyApp(ui = ui, server = server)