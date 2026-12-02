# ==============================================================================
# Packages
# ==============================================================================

# un-comment install.packages() to download packages
# install.packages(c("tidyverse","shiny", "ggrepel"))
library(tidyverse)
library(shiny)
library(ggrepel)

# ==============================================================================
# Importing Clean Data
# ==============================================================================
totals <- read_csv("data/njac_totals.csv")
scorecard <- read_csv("data/col_scorecard_njac.csv")

# ==============================================================================
# User Interface
# ==============================================================================

# creates the user interface
# fluidPage is a container, allows resizing of the window
ui <- fluidPage(
  titlePanel("Which NJAC Baseball Program Should a JUCO Transfer Pick?"),
  p(strong("Who this is for: "),
         "For a pitcher wanting to transfer to a New Jersey Athletic Conference (NJAC) program"),
  p(strong("The decision: "),
         "Which of the 10 NJAC Programs is the best fit"),
  
  h2("Pitching Data and Visualiations"),
  
  # figure 1
  h3(strong("Figure 1: "), "What are the Strikeouts versus Walks?"),
  plotOutput(outputId = "fig_1"),
  p("Each bar shows the raw count of strikeouts/walks per school. The best schools have lots of strikeouts and little walks, and vice versa. The schools are ordered by their Strikeout to Walk ratio (so/bb). This identifies the teams that strikeout batters without giving away free base runners. Higher ratio the better."),
  
  # figure 2
  h3(strong("Figure 2: "), "What is each schools pitching dominance?"),
  plotOutput(outputId = "fig_2"),
  p("ERA vs. WHIP illustrates each program's ability to limit baserunners and prevent runs. Teams toward the bottom-left demonstrate stronger overall pitching performance, combining fewer baserunners allowed with lower earned run averages. Innings pitched also provide important context, as teams with greater workloads demonstrate their ability to sustain performance over more innings."),
  
  h2("Financial Data and Visualiations"),
  
  # figure 3
  h3(strong("Figure 3: "), "How much does a year cost?"),
  selectInput(
    inputId = "pick_quantile",
    label = "Your family's income:",
    choices = c(
      "Any income (average)" = "avg_net_price",
      "$0 to $30,000"  = "net_price_inc_q1",
      "$30,001 to $48,000"  = "net_price_inc_q2",
      "$48,001 to $75,000"  = "net_price_inc_q3",
      "$75,001 to $110,000"  = "net_price_inc_q4",
      "$110,001 or more"  = "net_price_inc_q5"
    ),
    selected = "Any income (average)"
  ),
  plotOutput(outputId = "fig_3"),
  p("Net price is the average cost of one year (tuition, fees, books, housing, and food) minus
    grants and scholarships. It counts first-year, full-time, in-state students who received
    federal financial aid. It is an average, so your own price will depend on your aid offer and
    on whether you live at home."),
  
  # figure 4
  h3(strong("Figure 4: "), "How much should I expect to earn after graduation?")
)

# input - list of inputs
# output - list of outputs
# session - connects the server to the browser. need to update ui elements from the server
server <- function(input, output, session) {
  # ============================================================================
  # Figure 1
  # ============================================================================
  output$fig_1 <- renderPlot({
    totals <- totals |> select(school, Walks = bb, Strikeouts = so, `so/bb`)
    
    totals <- pivot_longer(
      totals,
      cols = c(Walks, Strikeouts),
      names_to = "stat",
      values_to = "value"
    )
    
    ggplot(totals, aes(x = value, y = fct_reorder(school, `so/bb`), fill = stat)) +
      geom_col(position = "dodge", width = 0.7) +
      scale_fill_manual(name = "Statistic", values = c("Walks" = "grey35", "Strikeouts" = "darkgray")) +
      labs(
        title = "Ramapo With the Most Strikeouts, Montclair State With the Least Walks. Rowan with the best SO/BB Ratio",
        subtitle = "Each school with their total strikeouts and walks in 2026",
        x = "Walks and Strikeouts",
        y = "School",
        caption = "Source: The Baseball Cube, NJAC Pitching Totals 2026"
      ) +
      theme_minimal()
  })
  
  # ============================================================================
  # Figure 2
  # ============================================================================
  output$fig_2 <- renderPlot({
    nudge_y_vals <- ifelse(totals$school == "Kean", 0.08 * diff(range(totals$era, na.rm = TRUE)), 0)
    
    ggplot(totals, aes(x = whip, y = era, label = school)) +
      geom_point(aes(size = ip)) +
      geom_text_repel(
        size = 5,
        nudge_y = nudge_y_vals,     # Pushes ONLY Kean straight up into open space
        box.padding = 0.6,
        point.padding = 0.5,
        min.segment.length = 0,
        segment.color = "grey50",
        force = 3,
        force_pull = 0.5,
        max.overlaps = Inf,
        seed = 42
      ) +
      labs(
        title = "Kean, Montclair, Rowan Among the Best NJAC Pitching Programs",
        subtitle = "Each point represents whip vs era, with the size indicating the amount of innings pitched",
        x = "WHIP",
        y = "ERA",
        size = "Innings Pitched",
        caption = "Source: The Baseball Cube, NJAC Pitching Totals 2026"
      )
  })
  
  # ============================================================================
  # Figure 3
  # ============================================================================
  output$fig_3 <- renderPlot({
    plot_data <- scorecard |> select(institution_name, .data[[input$pick_quantile]])
    
    # input$pick -> ALWAYS returns a string -> use .data[[input$pick]] to access the column
    # .data[] -> returns 1 col data frame of column matching input string
    # .data[[]] -> returns 1 col vector of column matching input string -> this is what x = needs to create the aesthetic
    ggplot(plot_data, aes(x = .data[[input$pick_quantile]], y = fct_reorder(institution_name, .data[[input$pick_quantile]]))) +
      geom_col() +
      geom_vline(xintercept = median(plot_data[[input$pick_quantile]]), linetype = "dashed") +
      labs(
        title = "Net Price for Each Income Quantile",
        subtitle = "Each bar is a schools yearly net price for the selected income quantile. The dashed line is the median for the quantile",
        x = "School",
        y = "Average Net Price",
        caption = "Source: U.S. Department of Education, College Scorecard, 2025-26"
      )+
      theme_minimal()
      
    
  })
  
  # ============================================================================
  # Figure 3
  # ============================================================================
  output$fig_4 <- renderPlot({
    
  })
}


# ==============================================================================
# Run the App
# ==============================================================================

shinyApp(ui, server)