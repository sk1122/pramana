import IndiaLaw.Corpus.R.LegalTenderInscribedNotesAct1964

namespace IndiaLaw.Corpus.R.LegalTenderInscribedNotesAct1964
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"legal-tender-inscribed-notes-act-1964", "3", "(2)"⟩, ⟨"legal-tender-inscribed-notes-act-1964", "1", ""⟩, "section 1"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LegalTenderInscribedNotesAct1964
