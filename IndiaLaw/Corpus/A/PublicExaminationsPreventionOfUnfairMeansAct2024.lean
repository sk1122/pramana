import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicExaminationsPreventionOfUnfairMeansAct2024
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(2)"]),
    ("3", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("12A", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("12B", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", [""])]


/-- Public Examinations Prevention of Unfair Means Act, 2024: every section's subdivision paths. Source: India Code the-public-examinations-prevention-of-unfair-means-act-2024. -/
def index : ActIndex := {
  id := "public-examinations-prevention-of-unfair-means-act-2024", title := "Public Examinations Prevention of Unfair Means Act, 2024",
  sections := s1}

theorem section_count : index.sections.length = 21 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PublicExaminationsPreventionOfUnfairMeansAct2024
