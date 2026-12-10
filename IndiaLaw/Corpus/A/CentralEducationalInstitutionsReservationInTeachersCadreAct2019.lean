import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(c)(i)", "(c)(ii)", "(c)(iii)", "(c)(iv)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(i)", "(ii)"])]


/-- Central Educational Institutions Reservation in Teachers Cadre Act, 2019: every section's subdivision paths. Source: India Code the-central-educational-institutions-reservation-in-teachers-cadre-act-2019. -/
def index : ActIndex := {
  id := "central-educational-institutions-reservation-in-teachers-cadre-act-2019", title := "Central Educational Institutions Reservation in Teachers Cadre Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
