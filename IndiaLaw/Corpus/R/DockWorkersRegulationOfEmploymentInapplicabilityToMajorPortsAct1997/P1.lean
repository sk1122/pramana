import IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentInapplicabilityToMajorPortsAct1997

namespace IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentInapplicabilityToMajorPortsAct1997
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"dock-workers-regulation-of-employment-inapplicability-to-major-ports-act-1997", "2", "(a)"⟩, ⟨"dock-workers-regulation-of-employment-inapplicability-to-major-ports-act-1997", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentInapplicabilityToMajorPortsAct1997
