import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianMuseumAct1910

namespace IndiaLaw.Corpus.R.IndianMuseumAct1910
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianMuseumAct1910.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-museum-act-1910", "8", "(1)"⟩, ⟨"indian-museum-act-1910", "8", "(2)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianMuseumAct1910
