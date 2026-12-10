import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ChiefElectionCommissionerAndOtherElectionCommissionersAppointmentConditionsOfServiceAndTermOfOfficeAct2023
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(5)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"])]


/-- Chief Election Commissioner and Other Election Commissioners Appointment Conditions of Service and Term of Office Act, 2023: every section's subdivision paths. Source: India Code the-chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023. -/
def index : ActIndex := {
  id := "chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", title := "Chief Election Commissioner and Other Election Commissioners Appointment Conditions of Service and Term of Office Act, 2023",
  sections := s1}

theorem section_count : index.sections.length = 21 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ChiefElectionCommissionerAndOtherElectionCommissionersAppointmentConditionsOfServiceAndTermOfOfficeAct2023
