import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HighCourtJudgesSalariesAndConditionsOfServiceAct1954
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(1)(a)", "(1)(c)", "(1)(c)(i)", "(1)(c)(ii)", "(1)(c)(iii)", "(1)(c)(iv)", "(1)(c)(v)", "(1)(f)", "(1)(g)", "(1)(gg)", "(1)(h)", "(1)(i)", "(1)(i)(ii)", "(1)(i)(iii)", "(1)(i)(i)", "(2)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)"]),
    ("4A", [""]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("5A", ["(1)", "(2)"]),
    ("6", ["", "(i)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("11", ["", "(a)", "(b)"]),
    ("13A", ["(1)"]),
    ("14", ["", "(a)", "(c)"]),
    ("14A", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", [""]),
    ("17A", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)", "(3)(i)"]),
    ("17B", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("22A", ["(1)", "(2)", "(2)(a)", "(2)(a)#2", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("23", ["(1)", "(2)", "(3)"]),
    ("23A", ["(1)", "(2)"]),
    ("23C", ["(1)", "(2)"]),
    ("23D", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(d)", "(2)(e)", "(3)", "(3)(a)", "(3)(a)#2"])]


/-- High Court Judges Salaries and Conditions of Service Act, 1954: every section's subdivision paths. Source: India Code the-high-court-judges-salaries-and-conditions-of-service-act-1954. -/
def index : ActIndex := {
  id := "high-court-judges-salaries-and-conditions-of-service-act-1954", title := "High Court Judges Salaries and Conditions of Service Act, 1954",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HighCourtJudgesSalariesAndConditionsOfServiceAct1954
