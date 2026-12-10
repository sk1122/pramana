import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(3)", "(1)#2", "(2)#2"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)"]),
    ("21", ["", "(i)", "(ii)", "(iii)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)", "(3)"]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)", "(3)(a)"])]


/-- Maintenance and Welfare of Parents and Senior Citizens Act, 2007: every section's subdivision paths. Source: India Code the-maintenance-and-welfare-of-parents-and-senior-citizens-act-2007. -/
def index : ActIndex := {
  id := "maintenance-and-welfare-of-parents-and-senior-citizens-act-2007", title := "Maintenance and Welfare of Parents and Senior Citizens Act, 2007",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007
