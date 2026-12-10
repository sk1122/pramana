import IndiaLaw.Corpus.R.LocalAuthoritiesLoansAct1914

namespace IndiaLaw.Corpus.R.LocalAuthoritiesLoansAct1914
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"local-authorities-loans-act-1914", "8", ""⟩, ⟨"local-authorities-loans-act-1914", "5", ""⟩, "section 5"⟩,
  ⟨⟨"local-authorities-loans-act-1914", "8", ""⟩, ⟨"local-authorities-loans-act-1914", "2", ""⟩, "section 2"⟩,
  ⟨⟨"local-authorities-loans-act-1914", "8", ""⟩, ⟨"local-authorities-loans-act-1914", "6", ""⟩, "section 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LocalAuthoritiesLoansAct1914
