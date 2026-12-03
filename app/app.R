# ==============================================================================
# Packages
# ==============================================================================

# un-comment install.packages() to download packages
# install.packages(c("tidyverse","shiny", "ggrepel"))
library(tidyverse)
library(shiny)
library(ggrepel)
library(shinyWidgets)
library(bslib)

# ==============================================================================
# Importing Clean Data
# ==============================================================================
totals <- read_csv("data/njac_totals.csv")
scorecard <- read_csv("data/col_scorecard_njac.csv")

# ==============================================================================
# Design Settings
# ==============================================================================

navy <- "#142B45"
blue <- "#2878A5"
orange <- "#E69B45"
gray <- "#64748B"

theme_dashboard <- function() {
  theme_minimal(base_size = 13) +
    theme(
      plot.title = element_text(
        face = "bold", size = 16, color = navy
      ),
      plot.subtitle = element_text(color = gray, size = 10),
      plot.caption = element_text(color = gray, size = 9, hjust = 0),
      axis.title = element_text(face = "bold", color = navy),
      axis.text = element_text(color = "#475569"),
      panel.grid.minor = element_blank(),
      panel.grid.major.y = element_blank(),
      panel.grid.major.x = element_line(color = "#E5EAF0"),
      plot.background = element_rect(fill = "white", color = NA),
      panel.background = element_rect(fill = "white", color = NA),
      legend.title = element_text(face = "bold")
    )
}

# ==============================================================================
# User Interface
# ==============================================================================

# creates the user interface
# fluidPage is a container, allows resizing of the window
ui <- fluidPage(
  
  titlePanel("Which NJAC Baseball Program Should a JUCO Transfer Pick?"),
  theme = bs_theme(
    version = 5,
    bootswatch = "flatly",
    primary = blue,
    secondary = navy,
    bg = "#F4F7FA",
    fg = navy
  ),
  p(strong("Who this is for: "),
         "For a pitcher wanting to transfer to a New Jersey Athletic Conference (NJAC) program"),
  p(strong("The decision: "),
         "Which of the 10 NJAC Programs is the best fit"),
  
  # ----------------------------------------------------------------------------
  
  h2("Pitching Data and Visualizations"),
  
  # figure 1
  h3(strong("01 | Which NJAC Programs Have the Most Dominant Pitching?")),
  radioGroupButtons(
    inputId = "pick_total",
    label = strong("Select Metric:"),
    choices = c(
      "ERA" = "era",
      "WHIP" = "whip",
      "Strikeout Rate (K/9)" = "so9",
      "Walk Rate (BB/9)" = "bb9"
    ),
    selected = "era",
    justified = TRUE
  ),
  card(
    class = "shadow-lg rounded-3 border-0",
    
    card_body(
      plotOutput("fig_1")
    )
  ),
  p("Switching between per-inning rates levels the playing field across different team workloads, highlighting how top staffs pair run prevention with strong strikeout-to-walk control. Lower values indicate better performance for ERA, WHIP, and Walk Rate, while higher values are better for Strikeout Rate."),
  
  # figure 2
  h3(strong("02 | Which Staffs Limit Contact vs. Prevent the Long Ball?")),
  card(
    class = "shadow-lg rounded-3 border-0",
    
    card_body(
      plotOutput("fig_2")
    )
  ),
  p("While Figure 1 captures overall run prevention and command, this chart reveals how teams give up damage when batters put the ball in play. Look at Kean, Rowan, and Montclair State—the three best pitching staffs in the conference—sitting together in the top-left quadrant with very low hit rates but slightly above-average home runs. Because they pound the strike zone, strike out batters, and rarely walk anyone (small dots), attacking hitters occasionally leads to a solo home run—which rarely hurts you when nobody is on base. Conversely, teams like TCNJ sit in the bottom-left quadrant alongside Ramapo because they keep the ball in the park, yet their overall pitching lags behind because high walk rates (larger dots) put tons of runners on base for free before a single hit even happens. Meanwhile, teams in the top-right like New Jersey City struggle across the board, compounding high hit and home run totals with frequent walks."),
  
  # ----------------------------------------------------------------------------
  
  h2("Financial Data and Visualizations"),
  
  # figure 3
  h3(strong("03 | How Much Does a Year Cost?")),
  selectInput(
    inputId = "pick_quantile",
    label = strong("Your family's income:"),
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
  card(
    class = "shadow-lg rounded-3 border-0",
    
    card_body(
      plotOutput("fig_3")
    )
  ),
  p("Net price is the average cost of one year (tuition, fees, books, housing, and food) minus
    grants and scholarships. It counts first-year, full-time, in-state students who received
    federal financial aid. It is an average, so your own price will depend on your aid offer and
    on whether you live at home."),
  
  # figure 4
  h3(strong("04 | How Do Graduation Odds and Post-College Earnings Compare?")),
  radioGroupButtons(
    inputId = "pick_earn",
    label = strong("Median Earn:"),
    choices = c("After 1 Year" = "median_earn_1yr", "After 5 Years" = "median_earn_5yr"),
    selected = "median_earn_1yr",
    justified = TRUE
  ),
  card(
    class = "shadow-lg rounded-3 border-0",
    
    card_body(
      plotOutput("fig_4")
    )
  ),
  p("This scatter plot compares 8-year transfer graduation rates against post-graduation median earnings across 10 New Jersey public universities, with dashed lines marking the dataset median for each metric. Rather than multiplying completion rate and earnings into a single expected-value figure, plotting them separately shows both sides of a student's expected payoff at once—highlighting institutions in the top-right quadrant (such as TCNJ, Rutgers-Camden, Rutgers-Newark, and Rowan) that combine above-median completion odds with strong graduate salaries, while distinguishing schools where high pay is offset by lower graduation rates."),
  
  # ----------------------------------------------------------------------------
  
  # What this cant tell you
  h3(strong("What This Dashboard Cannot Tell You")),
  p("While this dashboard compares NJAC programs across pitching performance, college costs, and post-graduation outcomes, numbers alone cannot capture the full picture of choosing a school or a baseball program:"),
  tags$ul(
    tags$li(strong("Roster Turnover and Future Trajectory:"), "Pitching stats are backward-looking snapshots of a single season. With the transfer portal and incoming recruiting classes, a staff can change dramatically overnight—for instance, although TCNJ posted weaker pitching numbers in 2026, adding several impact transfers and freshmen alters what the roster looks like going forward."),
    tags$li(strong("Playing Time, Development, and Culture:"), "Team-level metrics say nothing about individual opportunity. A deep, top-ranked staff may offer fewer innings to a newcomer than a rebuilding one, and statistics cannot measure coaching quality, clubhouse culture, or teammate relationships."),
    tags$li(strong("Your True Out-of-Pocket Cost:"), "College Scorecard net price figures only track full-time, first-time, in-state students who received federal Title IV aid. They exclude transfer students, part-time students, non-aid/merit-only students, and out-of-state tuition, and use fixed nominal income brackets rather than inflation-adjusted tiers—meaning an individual financial aid offer can differ substantially."),
    tags$li(strong("Transfer Outcomes and Non-Traditional Students:"), "Standard completion metrics often miss part-time or spring entrants and can misclassify students who transfer out and graduate elsewhere as dropouts if schools do not report transfer-out outcomes. Even where transfer-specific completion rates are tracked, cohorts vary widely across institutions."),
    tags$li(strong("Major-Specific Pay and Graduate School:"), "Median earnings only cover federally aided students who are working and not enrolled in graduate school—meaning students pursuing advanced degrees (such as medical, law, or master's programs) are excluded during those years. Furthermore, school-wide medians mask huge pay gaps across majors (which often vary more within a single university than between different universities).")
  )
)

server <- function(input, output, session) {
  # ============================================================================
  # Figure 1
  # ============================================================================
  output$fig_1 <- renderPlot({
    
    plot_data <- totals |> select(
      school,
      era,
      whip,
      so9,
      bb9
    )
    
    # dynamic labels to change with the visual changing
    x_labels <- c(
      "era" = "Earned Run Average (ERA)",
      "whip" = "Walks and Hits per Inning Pitched (WHIP)",
      "so9" = "Strikeouts per 9 Innings (K/9)",
      "bb9" = "Walks per 9 Innings (BB/9)"
    )
    
    # sort era, whip, bb/9 opposite of so9, so so9 values are descending and rest are ascending
    sort_val <- if (input$pick_total == "so9") plot_data[[input$pick_total]] else -plot_data[[input$pick_total]]
    
    ggplot(plot_data, aes(x = .data[[input$pick_total]], y = reorder(school, sort_val))) +
      geom_col(fill = blue, width = 0.7) +
      labs(
        title = "Kean, Montclair State, and Rowan Lead NJAC Pitching Across Key Metrics",
        subtitle = "One bar represents a school and its metric.",
        x = x_labels[[input$pick_total]],
        y = "", # omit the y-axis label, it is self explanatory
        caption = "Source: The Baseball Cube, NJAC Pitching Totals 2026"
      ) +
      theme_dashboard()
    
  })
  
  # ============================================================================
  # Figure 2
  # ============================================================================
  output$fig_2 <- renderPlot({
    
    plot_data <- totals |> select(school, h9, hr9, bb9)
    
    # average benchmarks
    h9_avg <- mean(plot_data$h9, na.rm = TRUE)
    hr9_avg <- mean(plot_data$hr9, na.rm = TRUE)
    
    ggplot(plot_data, aes(x = h9, y = hr9, size = bb9, label = school)) +
      geom_point(color = blue, alpha = 0.8) +
      geom_text_repel(
        size = 5,
        box.padding = 0.5,
        point.padding = 0.4,
        min.segment.length = 0,
        segment.color = "grey50",
        force = 2,
        force_pull = 0.5,
        max.overlaps = Inf,
        seed = 42
      ) +
      geom_vline(xintercept = h9_avg, linetype = "dashed", color = orange) +
      geom_hline(yintercept = hr9_avg, linetype= "dashed", color = orange) +
      labs(
        title = "Ramapo Dominates Contact Suppression, While Top Staffs Limit Both Hits and Walks",
        subtitle = "2026 H/9 vs. HR/9, sized by walks per 9 innings (BB/9); dashed lines mark conference averages.",
        x = "Hits Allowed per 9 Innings (H/9)",
        y = "Home Runs Allowed per 9 Innings (HR/9)",
        size = "Walks per 9 Innings (BB/9)",
        caption = "Source: The Baseball Cube, NJAC Pitching Totals 2026"
      ) +
      theme_dashboard()
    
  })
  
  # ============================================================================
  # Figure 3
  # ============================================================================
  output$fig_3 <- renderPlot({
    
    plot_data <- scorecard |> select(institution_name, .data[[input$pick_quantile]])
    
    ggplot(plot_data, aes(x = .data[[input$pick_quantile]], y = fct_reorder(institution_name, .data[[input$pick_quantile]]))) +
      geom_col(fill = blue, width = 0.7) +
      geom_vline(xintercept = median(plot_data[[input$pick_quantile]]), linetype = "dashed", color = orange) +
      scale_x_continuous(labels = scales::label_dollar()) +
      labs(
        title = "TCNJ, Stockton, and Rowan Carry the Highest Net Prices Across NJ Public Universities",
        subtitle = "Yearly net price after grants and scholarships for the selected income bracket; dashed line marks the median.",
        x = "Average Net Price ($)",
        y = "School",
        caption = "Source: U.S. Department of Education, College Scorecard, 2025-26"
      ) +
      theme_dashboard()
      
  })
  
  # ============================================================================
  # Figure 4
  # ============================================================================
  output$fig_4 <- renderPlot({
    
    plot_data <- scorecard |> select(
      institution_name,
      grad_rate_8yr,
      median_earn_1yr,
      median_earn_5yr
    )
    
    # median benchmarks
    grad_median = median(plot_data$grad_rate_8yr)
    median_earn_median = median(as.numeric(plot_data[[input$pick_earn]]))
    
    # dynamic labels to change with the visual changing
    y_labels <- c(
      "median_earn_5yr" = "Median Earnings 5 Years After Graduation ($)",
      "median_earn_1yr" = "Median Earnings 1 Year After Graduation ($)"
    )

    ggplot(plot_data, aes(x = grad_rate_8yr, y = as.numeric(.data[[input$pick_earn]]), label = institution_name)) +
      geom_point(color = blue, size = 3.5, alpha = 0.85) +
      geom_vline(xintercept = grad_median, linetype = "dashed", color = orange) + 
      geom_hline(yintercept = median_earn_median, linetype = "dashed", color = orange) +
      geom_text_repel(
        nudge_y = ifelse(scorecard$institution_name == "Rowan University", 700,
                         ifelse(scorecard$institution_name == "Montclair State University", -700, 0)),
        nudge_x = ifelse(scorecard$institution_name == "Montclair State University", 0.008,
                         ifelse(scorecard$institution_name == "Rutgers University-Newark", -0.006, 0)),
        size = 5,
        box.padding = 0.5,
        point.padding = 0.4,
        min.segment.length = 0,
        segment.color = "grey50",
        force = 2,
        force_pull = 0.5,
        max.overlaps = Inf,
        seed = 42
      ) +
      scale_y_continuous(labels = scales::label_dollar()) +
      labs(
        title = "Rutgers and TCNJ Lead NJ Public Universities in Both Graduation Odds and Graduate Pay",
        subtitle = "Each point represents a New Jersey public university; dashed lines mark the dataset medians for transfer graduation rate and graduate earnings.",
        x = "Graduation Rate 8 Years After Entry",
        y = y_labels[[input$pick_earn]],
        caption = "Source: U.S. Department of Education, College Scorecard, 2025-26"
      ) +
      theme_dashboard()

  })
}

# ==============================================================================
# Run the App
# ==============================================================================

shinyApp(ui, server)