import IndiaLaw.Corpus.R.TokyoConventionAct1975

namespace IndiaLaw.Corpus.R.TokyoConventionAct1975
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"tokyo-convention-act-1975", "2", "(2)"⟩, ⟨"tokyo-convention-act-1975", "5", ""⟩, "section 5"⟩,
  ⟨⟨"tokyo-convention-act-1975", "3", "(3)"⟩, ⟨"tokyo-convention-act-1975", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(1)(a)(i)"⟩, ⟨"tokyo-convention-act-1975", "5", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(1)(a)(i)"⟩, ⟨"tokyo-convention-act-1975", "5", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(3)"⟩, ⟨"tokyo-convention-act-1975", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(4)(a)"⟩, ⟨"tokyo-convention-act-1975", "5", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(5)(a)(i)"⟩, ⟨"tokyo-convention-act-1975", "5", "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩,
  ⟨⟨"tokyo-convention-act-1975", "5", "(6)(a)"⟩, ⟨"tokyo-convention-act-1975", "5", "(5)(a)"⟩, "clause (a) of sub-section (5)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TokyoConventionAct1975
