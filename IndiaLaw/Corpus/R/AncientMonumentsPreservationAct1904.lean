import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AncientMonumentsPreservationAct1904

namespace IndiaLaw.Corpus.R.AncientMonumentsPreservationAct1904
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AncientMonumentsPreservationAct1904.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"ancient-monuments-preservation-act-1904", "16", ""⟩, ⟨"ancient-monuments-preservation-act-1904", "7", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AncientMonumentsPreservationAct1904
