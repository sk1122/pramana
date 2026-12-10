import IndiaLaw.Corpus.R.WhitePhosphorusMatchesProhibitionAct1913

namespace IndiaLaw.Corpus.R.WhitePhosphorusMatchesProhibitionAct1913
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"white-phosphorus-matches-prohibition-act-1913", "1", "(2)"⟩, ⟨"white-phosphorus-matches-prohibition-act-1913", "6", ""⟩, "section 6"⟩,
  ⟨⟨"white-phosphorus-matches-prohibition-act-1913", "5", "(2)"⟩, ⟨"white-phosphorus-matches-prohibition-act-1913", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"white-phosphorus-matches-prohibition-act-1913", "6", "(2)"⟩, ⟨"white-phosphorus-matches-prohibition-act-1913", "6", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.WhitePhosphorusMatchesProhibitionAct1913
