import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(e)", "(f)", "(g)", "(h)", "(i)", "(k)", "(l)", "(m)", "(n)"]),
    ("4", ["(1)", "(1A)", "(2)"]),
    ("5", ["", "(a)", "(b)", "(c)"]),
    ("5A", ["", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(2)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["", "(a)", "(b)"]),
    ("11", ["", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("11A", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("12", ["", "(a)", "(c)", "(d)", "(e)", "(f)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("22", ["(1)", "(2)", "(3)", "(4)"]),
    ("23", [""]),
    ("24", ["", "(a)", "(b)"]),
    ("25", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(g)(i)", "(j)", "(k)", "(l)", "(m)"]),
    ("26", ["(1)", "(2)", "(3)", "(4)"]),
    ("27", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("28", ["(1)", "(2)", "(3)"]),
    ("29", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)"]),
    ("31", ["(1)", "(3)", "(4)", "(5)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("33", ["(1)", "(2)", "(4)"]),
    ("34", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("35", ["", "(a)"]),
    ("36", ["(1)", "(2)"]),
    ("37", ["", "(a)", "(b)", "(d)", "(f)", "(g)", "(h)", "(a)#2", "(b)#2", "(c)"])]


/-- National Institutes of Technology Science Education and Research Act, 2007: every section's subdivision paths. Source: India Code the-national-institutes-of-technology-science-education-and-research-act-2007. -/
def index : ActIndex := {
  id := "national-institutes-of-technology-science-education-and-research-act-2007", title := "National Institutes of Technology Science Education and Research Act, 2007",
  sections := s1}

theorem section_count : index.sections.length = 39 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["31", "33"] := by decide +kernel

end IndiaLaw.Corpus.A.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007
