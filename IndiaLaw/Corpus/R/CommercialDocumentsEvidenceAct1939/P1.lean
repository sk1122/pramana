import IndiaLaw.Corpus.R.CommercialDocumentsEvidenceAct1939

namespace IndiaLaw.Corpus.R.CommercialDocumentsEvidenceAct1939
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"commercial-documents-evidence-act-1939", "1", "(2)"⟩, ⟨"commercial-documents-evidence-act-1939", "1", "(2)"⟩, "sub-section (2) of section 1 of the Commercial Documents Evidence Act, 1939"⟩,
  ⟨⟨"commercial-documents-evidence-act-1939", "4", ""⟩, ⟨"commercial-documents-evidence-act-1939", "2", ""⟩, "sections 2 and 3"⟩,
  ⟨⟨"commercial-documents-evidence-act-1939", "4", ""⟩, ⟨"commercial-documents-evidence-act-1939", "3", ""⟩, "sections 2 and 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CommercialDocumentsEvidenceAct1939
