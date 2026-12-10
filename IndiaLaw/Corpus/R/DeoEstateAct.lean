import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DeoEstateAct

namespace IndiaLaw.Corpus.R.DeoEstateAct
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DeoEstateAct.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"deo-estate-act", "3", ""⟩, ⟨"deo-estate-act", "2", "(4)"⟩, "clause (4)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DeoEstateAct
