import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalJudicialAppointmentsCommissionAct2014
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"])]


/-- National Judicial Appointments Commission Act, 2014: every section's subdivision paths. Source: India Code the-national-judicial-appointments-commission-act-2014. -/
def index : ActIndex := {
  id := "national-judicial-appointments-commission-act-2014", title := "National Judicial Appointments Commission Act, 2014",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalJudicialAppointmentsCommissionAct2014
