import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProtectionOfCivilRightsAct1955
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(aa)", "(b)", "(c)", "(d)", "(d)(i)", "(da)", "(db)", "(e)", "(e)(i)", "(e)(ii)"]),
    ("3", ["", "(a)"]),
    ("4", ["", "(i)"]),
    ("5", ["", "(a)"]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(a)#2", "(1)(a)(i)", "(1A)", "(2)", "(2)(i)"]),
    ("7A", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("10A", ["(1)", "(2)", "(4)", "(5)"]),
    ("11", ["", "(a)", "(b)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(2)(a)"]),
    ("14A", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(2)(a)"]),
    ("15A", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(3)", "(4)"]),
    ("16", [""]),
    ("16A", [""]),
    ("16B", ["(1)", "(2)"]),
    ("17", ["", "(a)", "(b)", "(c)", "(d)"])]


/-- Protection of Civil Rights Act, 1955: every section's subdivision paths. Source: India Code the-protection-of-civil-rights-act-1955. -/
def index : ActIndex := {
  id := "protection-of-civil-rights-act-1955", title := "Protection of Civil Rights Act, 1955",
  sections := s1}

theorem section_count : index.sections.length = 23 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["10A"] := by decide +kernel

end IndiaLaw.Corpus.A.ProtectionOfCivilRightsAct1955
