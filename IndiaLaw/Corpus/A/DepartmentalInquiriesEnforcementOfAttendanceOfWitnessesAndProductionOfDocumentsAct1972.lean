import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DepartmentalInquiriesEnforcementOfAttendanceOfWitnessesAndProductionOfDocumentsAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)"]),
    ("3", ["", "(a)", "(a)(i)", "(b)", "(c)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"])]


/-- Departmental Inquiries Enforcement of Attendance of Witnesses and Production of Documents Act, 1972: every section's subdivision paths. Source: India Code the-departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972. -/
def index : ActIndex := {
  id := "departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", title := "Departmental Inquiries Enforcement of Attendance of Witnesses and Production of Documents Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DepartmentalInquiriesEnforcementOfAttendanceOfWitnessesAndProductionOfDocumentsAct1972
