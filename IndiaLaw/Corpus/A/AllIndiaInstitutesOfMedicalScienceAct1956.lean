import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AllIndiaInstitutesOfMedicalScienceAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(aa)", "(aa)(i)", "(ab)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(a)", "(aa)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("11", ["(1)", "(1A)", "(2)", "(3)", "(4)", "(5)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["", "(a)", "(b)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(f)(ii)", "(f)(iii)", "(f)(iv)", "(f)(v)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)"]),
    ("15", [""]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)", "(4)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["", "(a)", "(b)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("27A", [""]),
    ("27B", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(2)"]),
    ("27C", [""]),
    ("27D", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)"]),
    ("29", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(2)", "(3)"])]


/-- All India Institutes of Medical Science Act, 1956: every section's subdivision paths. Source: India Code the-all-india-institutes-of-medical-science-act-1956. -/
def index : ActIndex := {
  id := "all-india-institutes-of-medical-science-act-1956", title := "All India Institutes of Medical Science Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AllIndiaInstitutesOfMedicalScienceAct1956
