import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralEducationalInstitutionsReservationInAdmissionAct2006
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(d)(i)", "(d)(ii)", "(d)(iii)", "(d)(iv)", "(d)(v)", "(e)", "(f)", "(g)", "(h)", "(i)", "(ia)", "(ib)", "(j)"]),
    ("3", ["", "(i)", "(ii)", "(iii)", "(iii)(a)", "(iii)(b)"]),
    ("4", ["", "(b)", "(c)", "(d)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)"])]


/-- Central Educational Institutions Reservation in Admission Act, 2006: every section's subdivision paths. Source: India Code the-central-educational-institutions-reservation-in-admission-act-2006. -/
def index : ActIndex := {
  id := "central-educational-institutions-reservation-in-admission-act-2006", title := "Central Educational Institutions Reservation in Admission Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralEducationalInstitutionsReservationInAdmissionAct2006
