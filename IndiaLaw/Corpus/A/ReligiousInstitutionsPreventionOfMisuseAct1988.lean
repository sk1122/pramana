import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ReligiousInstitutionsPreventionOfMisuseAct1988
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(f)"]),
    ("3", ["", "(a)"]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(2)#2", "(3)", "(4)", "(5)"])]


/-- Religious Institutions Prevention of Misuse Act, 1988: every section's subdivision paths. Source: India Code the-religious-institutions-prevention-of-misuse-act-1988. -/
def index : ActIndex := {
  id := "religious-institutions-prevention-of-misuse-act-1988", title := "Religious Institutions Prevention of Misuse Act, 1988",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ReligiousInstitutionsPreventionOfMisuseAct1988
