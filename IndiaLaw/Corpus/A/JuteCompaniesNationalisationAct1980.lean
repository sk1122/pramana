import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JuteCompaniesNationalisationAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(1)(a)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", ["", "(a)", "(b)"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(6)", "(7)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", ["", "(a)", "(b)"]),
    ("27", ["", "(a)"]),
    ("28", ["", "(a)"]),
    ("29", ["(1)", "(2)", "(2)(a)"]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("33", [""])]


/-- Jute Companies Nationalisation Act, 1980: every section's subdivision paths. Source: India Code the-jute-companies-nationalisation-act-1980. -/
def index : ActIndex := {
  id := "jute-companies-nationalisation-act-1980", title := "Jute Companies Nationalisation Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JuteCompaniesNationalisationAct1980
