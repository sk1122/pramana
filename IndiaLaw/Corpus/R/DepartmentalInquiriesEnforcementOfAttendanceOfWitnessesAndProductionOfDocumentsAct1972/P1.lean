import IndiaLaw.Corpus.R.DepartmentalInquiriesEnforcementOfAttendanceOfWitnessesAndProductionOfDocumentsAct1972

namespace IndiaLaw.Corpus.R.DepartmentalInquiriesEnforcementOfAttendanceOfWitnessesAndProductionOfDocumentsAct1972
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "4", "(1)"⟩, ⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "5", ""⟩, "section 5"⟩,
  ⟨⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "4", "(2)"⟩, ⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "5", "(1)"⟩, ⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "4", ""⟩, "section 4"⟩,
  ⟨⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "5", "(2)"⟩, ⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "6", ""⟩, ⟨"departmental-inquiries-enforcement-of-attendance-of-witnesses-and-production-of-documents-act-1972", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DepartmentalInquiriesEnforcementOfAttendanceOfWitnessesAndProductionOfDocumentsAct1972
