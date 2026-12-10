import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalInstitutesOfPharmaceuticalEducationAndResearchAct1998
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"]),
    ("3", ["", "(a)", "(b)", "(c)", "(ca)", "(d)", "(e)", "(f)", "(g)", "(ga)", "(gb)", "(gc)", "(h)", "(i)", "(j)"]),
    ("4", ["(1)", "(2)", "(2A)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(4)", "(5)", "(6)"]),
    ("4A", [""]),
    ("5", [""]),
    ("6", ["", "(a)", "(aa)", "(b)"]),
    ("7", ["", "(i)", "(ii)", "(iia)", "(iia)(iii)", "(iia)(iv)", "(iia)(v)", "(iia)(vi)", "(iia)(vii)", "(iia)(viii)", "(iia)(ix)", "(iia)(x)", "(xa)", "(xa)(xi)", "(xa)(xii)", "(xa)(xiii)", "(xa)(xiv)"]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["", "(a)", "(b)"]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("22", ["", "(a)", "(b)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)"]),
    ("24", ["(1)", "(2)"]),
    ("25", ["", "(a)"]),
    ("26", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("27", ["(1)", "(2)", "(3)", "(4)"]),
    ("28", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("29", ["(1)", "(2)", "(3)"]),
    ("30", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("30A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(3)"]),
    ("30B", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("30C", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"]),
    ("30D", ["(1)", "(2)", "(3)"]),
    ("30E", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("31", ["", "(a)"]),
    ("32", [""]),
    ("33", ["", "(a)", "(b)"]),
    ("33A", [""]),
    ("34", ["(1)", "(2)"]),
    ("35", ["", "(a)", "(b)"]),
    ("36", ["(1)", "(2)", "(3)"]),
    ("37", ["(1)", "(2)"])]


/-- National Institutes of Pharmaceutical Education and Research Act, 1998: every section's subdivision paths. Source: India Code the-national-institutes-of-pharmaceutical-education-and-research-act-1998. -/
def index : ActIndex := {
  id := "national-institutes-of-pharmaceutical-education-and-research-act-1998", title := "National Institutes of Pharmaceutical Education and Research Act, 1998",
  sections := s1}

theorem section_count : index.sections.length = 44 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalInstitutesOfPharmaceuticalEducationAndResearchAct1998
