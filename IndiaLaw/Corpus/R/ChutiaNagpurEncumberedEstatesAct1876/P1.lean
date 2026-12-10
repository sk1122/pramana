import IndiaLaw.Corpus.R.ChutiaNagpurEncumberedEstatesAct1876

namespace IndiaLaw.Corpus.R.ChutiaNagpurEncumberedEstatesAct1876
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"chutia-nagpur-encumbered-estates-act-1876", "17", ""⟩, ⟨"chutia-nagpur-encumbered-estates-act-1876", "19", ""⟩, "Section 19"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ChutiaNagpurEncumberedEstatesAct1876
