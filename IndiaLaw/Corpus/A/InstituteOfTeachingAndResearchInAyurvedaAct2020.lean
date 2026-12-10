import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InstituteOfTeachingAndResearchInAyurvedaAct2020
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("12", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)", "(d)(i)", "(d)(ii)", "(d)(iii)", "(d)(iv)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)"]),
    ("14", [""]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)", "(4)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("28", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(2)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", ["", "(a)", "(b)", "(b)(ii)", "(b)#2", "(c)"])]


/-- Institute of Teaching and Research in Ayurveda Act, 2020: every section's subdivision paths. Source: India Code the-institute-of-teaching-and-research-in-ayurveda-act-2020. -/
def index : ActIndex := {
  id := "institute-of-teaching-and-research-in-ayurveda-act-2020", title := "Institute of Teaching and Research in Ayurveda Act, 2020",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InstituteOfTeachingAndResearchInAyurvedaAct2020
