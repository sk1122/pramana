import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InterServicesOrganisationsCommandControlAndDisciplineAct2023
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)"])]


/-- Inter Services Organisations Command Control and Discipline Act, 2023: every section's subdivision paths. Source: India Code the-inter-services-organisations-command-control-and-discipline-act-2023. -/
def index : ActIndex := {
  id := "inter-services-organisations-command-control-and-discipline-act-2023", title := "Inter Services Organisations Command Control and Discipline Act, 2023",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InterServicesOrganisationsCommandControlAndDisciplineAct2023
