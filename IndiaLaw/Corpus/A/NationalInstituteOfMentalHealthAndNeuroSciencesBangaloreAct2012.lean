import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalInstituteOfMentalHealthAndNeuroSciencesBangaloreAct2012
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)"]),
    ("31", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(d)(ii)", "(1)(d)(iii)", "(1)(d)(iv)", "(1)(d)(v)", "(1)(e)", "(1)(f)", "(2)"]),
    ("32", [""]),
    ("33", ["(1)", "(2)", "(2)(b)"])]


/-- National Institute of Mental Health and Neuro Sciences Bangalore Act, 2012: every section's subdivision paths. Source: India Code the-national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012. -/
def index : ActIndex := {
  id := "national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", title := "National Institute of Mental Health and Neuro Sciences Bangalore Act, 2012",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalInstituteOfMentalHealthAndNeuroSciencesBangaloreAct2012
