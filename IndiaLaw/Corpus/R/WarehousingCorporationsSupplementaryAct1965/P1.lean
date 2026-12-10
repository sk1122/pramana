import IndiaLaw.Corpus.R.WarehousingCorporationsSupplementaryAct1965

namespace IndiaLaw.Corpus.R.WarehousingCorporationsSupplementaryAct1965
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"warehousing-corporations-supplementary-act-1965", "2", ""⟩, ⟨"warehousing-corporations-supplementary-act-1965", "1", ""⟩, "section 1"⟩,
  ⟨⟨"warehousing-corporations-supplementary-act-1965", "2", ""⟩, ⟨"warehousing-corporations-act-1962", "11", ""⟩, "Section 11 and 24 of the Warehousing Corporations Act, 1962"⟩,
  ⟨⟨"warehousing-corporations-supplementary-act-1965", "2", ""⟩, ⟨"warehousing-corporations-act-1962", "24", ""⟩, "Section 11 and 24 of the Warehousing Corporations Act, 1962"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.WarehousingCorporationsSupplementaryAct1965
