import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ComptrollerAuditorGeneralSDutiesPowersAndConditionsOfServiceAct1971
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6A)", "(6A)(a)", "(6B)", "(6B)(a)", "(6C)", "(6C)(a)", "(6C)(a)(i)", "(6C)(b)", "(6D)", "(7)", "(8)", "(8)(a)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(i)#2", "(2)", "(2)(i)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["", "(a)", "(b)"]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("19A", ["(1)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""])]


/-- Comptroller Auditor General S Duties Powers and Conditions of Service Act, 1971: every section's subdivision paths. Source: India Code the-comptroller-auditor-general-s-duties-powers-and-conditions-of-service-act-1971. -/
def index : ActIndex := {
  id := "comptroller-auditor-general-s-duties-powers-and-conditions-of-service-act-1971", title := "Comptroller Auditor General S Duties Powers and Conditions of Service Act, 1971",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ComptrollerAuditorGeneralSDutiesPowersAndConditionsOfServiceAct1971
