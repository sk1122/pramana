import IndiaLaw.Corpus.R.SuitsValuationAct1887

namespace IndiaLaw.Corpus.R.SuitsValuationAct1887
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"suits-valuation-act-1887", "3", "(1)"⟩, ⟨"suits-valuation-act-1887", "7", ""⟩, "section 7"⟩,
  ⟨⟨"suits-valuation-act-1887", "4", ""⟩, ⟨"suits-valuation-act-1887", "7", ""⟩, "section 7"⟩,
  ⟨⟨"suits-valuation-act-1887", "5", "(1)"⟩, ⟨"suits-valuation-act-1887", "3", ""⟩, "section 3"⟩,
  ⟨⟨"suits-valuation-act-1887", "6", ""⟩, ⟨"suits-valuation-act-1887", "3", ""⟩, "section 3"⟩,
  ⟨⟨"suits-valuation-act-1887", "8", ""⟩, ⟨"suits-valuation-act-1887", "7", ""⟩, "section 7"⟩,
  ⟨⟨"suits-valuation-act-1887", "9", ""⟩, ⟨"suits-valuation-act-1887", "7", ""⟩, "section 7"⟩,
  ⟨⟨"suits-valuation-act-1887", "11", "(2)"⟩, ⟨"suits-valuation-act-1887", "11", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SuitsValuationAct1887
