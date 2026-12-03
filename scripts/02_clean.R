# ==============================================================================
# Narrowing College Scorecard
# ==============================================================================

njac <- c(
  "The College of New Jersey",
  "Rowan University",
  "Kean University",
  "Montclair State University",
  "Ramapo College of New Jersey",
  "Rutgers University-Camden",
  "Rutgers University-Newark",
  "Stockton University",
  "William Paterson University of New Jersey",
  "New Jersey City University"
)

col_scorecard_njac <- college_scorecard |>
  select(
    # Institutional Context
    unit_id           = UNITID,         # The unique 6-digit federal identification number assigned to each postsecondary institution in IPEDS.
    ope_id            = OPEID,          # The Office of Postsecondary Education identification number used to track Title IV financial aid eligibility.
    institution_name  = INSTNM,         # The official name of the college or university as reported to the federal government.
    undergrad_size    = UGDS,           # Total count of degree- or certificate-seeking undergraduate students enrolled during the fall census.
    acceptance_rate   = ADM_RATE,       # The share of undergraduate applicants who are offered admission to the institution in the fall term.
    pct_pell          = PCTPELL_DCS,    # Share of undergraduate students receiving federal Pell Grants, serving as a proxy for low-income student enrollment.
    pct_part_time     = PPTUG_EF,       # Share of enrolled undergraduates taking less than a full-time course load.
    
    # Cost & Affordability
    avg_net_price     = NPT4_PUB,       # Average annual cost of attendance (tuition, fees, living expenses) minus grant and scholarship aid for in-state Title IV students.
    net_price_inc_q1  = NPT41_PUB,      # $0 - $30k     Average annual net price for students from families earning $0–$30,000 per year.
    net_price_inc_q2  = NPT42_PUB,      # $30k - $48k
    net_price_inc_q3  = NPT43_PUB,      # $48k - $75k
    net_price_inc_q4  = NPT44_PUB,      # $75k - $110k
    net_price_inc_q5  = NPT45_PUB,      # $110k+
    in_state_tuition  = TUITIONFEE_IN,  # Annual sticker price for published tuition and mandatory fees for New Jersey residents.
    room_board_on     = ROOMBOARD_ON,   # Estimated annual institution-reported cost for on-campus housing and meal plans.
    room_board_off    = ROOMBOARD_OFF,  # Estimated annual living expenses for students residing off-campus (not with family).
    
    # Student Debt & Repayment
    pct_fed_loan      = PCTFLOAN_DCS,            # Percentage of undergraduate students who take out federal Direct Loans during the academic year.
    median_debt_all   = DEBT_MDN,                # Cumulative median federal loan principal accumulated by all student borrowers upon leaving the institution.
    median_debt_grad  = GRAD_DEBT_MDN,           # Cumulative median federal loan principal accumulated specifically by students who successfully completed their degree.
    median_parent_plus = PLUS_DEBT_INST_MD,      # Cumulative median federal loan debt borrowed by parents on behalf of students attending the school.
    repay_prog_1yr    = BBRR1_FED_UG_MAKEPROG,   # Share of federal loan borrowers who are actively making progress on reducing their loan principal balance 1 year after entering repayment.
    repay_prog_4yr    = BBRR4_FED_UG_MAKEPROG,   # Share of federal loan borrowers who are actively making progress on reducing their loan principal balance 5 years after entering repayment.
    
    # Retention & Graduation Outcomes
    retention_rate_ft = RET_FT4_POOLED,   # Percentage of first-time, full-time bachelor's degree-seeking freshmen who return to the school for their sophomore year.
    grad_rate_6yr     = C150_4_POOLED,    # Percentage of first-time, full-time undergraduate students who complete their degree within 6 years (150% of standard time).
    grad_rate_8yr     = OMAWDP8_FTNFT_POOLED,     # Percentage of full-time, non-first-time (transfer) students who graduated within 8 years of entry, pooled across a rolling 2-year window (or 4 years for smaller cohorts).
    
    # Post-Graduation Earnings & ROI
    median_earn_1yr   = MD_EARN_WNE_1YR,  # Median annual earnings of working alumni 1 year after leaving the institution.
    median_earn_5yr   = MD_EARN_WNE_5YR,  # Median annual earnings of working alumni 5 years after graduating.
    pct_earn_above_hs = GT_THRESHOLD_1YR  # Share of former students working full-time who earn more than the median wage of a high school graduate 1 year after leaving.
  ) |> 
  filter(institution_name %in% njac)

write_csv(col_scorecard_njac, "app/data/col_scorecard_njac.csv")

