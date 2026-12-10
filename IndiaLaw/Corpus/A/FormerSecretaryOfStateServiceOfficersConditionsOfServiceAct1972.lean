import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FormerSecretaryOfStateServiceOfficersConditionsOfServiceAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["", "(a)", "(a)(i)", "(b)"]),
    ("4", ["", "(a)", "(a)(i)", "(b)"]),
    ("5", [""]),
    ("6", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(c)"]),
    ("7", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("10A", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", [""])]


/-- Former Secretary of State Service Officers Conditions of Service Act, 1972: every section's subdivision paths. Source: India Code the-former-secretary-of-state-service-officers-conditions-of-service-act-1972. -/
def index : ActIndex := {
  id := "former-secretary-of-state-service-officers-conditions-of-service-act-1972", title := "Former Secretary of State Service Officers Conditions of Service Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FormerSecretaryOfStateServiceOfficersConditionsOfServiceAct1972
