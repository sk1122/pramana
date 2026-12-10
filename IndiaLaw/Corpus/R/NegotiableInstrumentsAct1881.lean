import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881

namespace IndiaLaw.Corpus.R.NegotiableInstrumentsAct1881
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"negotiable-instruments-act-1881", "78", ""⟩, ⟨"negotiable-instruments-act-1881", "82", "(c)"⟩, "clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NegotiableInstrumentsAct1881
