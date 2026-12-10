import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HandloomsReservationOfArticlesForProductionAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)"]),
    ("11", ["", "(a)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)"]),
    ("14", [""]),
    ("15", ["", "(a)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)"])]


/-- Handlooms Reservation of Articles for Production Act, 1985: every section's subdivision paths. Source: India Code the-handlooms-reservation-of-articles-for-production-act-1985. -/
def index : ActIndex := {
  id := "handlooms-reservation-of-articles-for-production-act-1985", title := "Handlooms Reservation of Articles for Production Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HandloomsReservationOfArticlesForProductionAct1985
