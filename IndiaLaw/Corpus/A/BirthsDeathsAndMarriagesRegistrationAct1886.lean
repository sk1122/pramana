import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BirthsDeathsAndMarriagesRegistrationAct1886
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)"]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(2)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", ["", "(a)"]),
    ("20", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("21", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", [""]),
    ("24", ["(1)"]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(2)"]),
    ("32", [""]),
    ("33", ["(1)", "(2)"]),
    ("34", ["(1)", "(2)", "(3)"]),
    ("35", ["(1)", "(2)"]),
    ("35A", ["(1)", "(2)"]),
    ("36", ["(1)", "(2)", "(2)(a)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)", "(4)"])]


/-- Births Deaths and Marriages Registration Act, 1886: every section's subdivision paths. Source: India Code the-births-deaths-and-marriages-registration-act-1886. -/
def index : ActIndex := {
  id := "births-deaths-and-marriages-registration-act-1886", title := "Births Deaths and Marriages Registration Act, 1886",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BirthsDeathsAndMarriagesRegistrationAct1886
