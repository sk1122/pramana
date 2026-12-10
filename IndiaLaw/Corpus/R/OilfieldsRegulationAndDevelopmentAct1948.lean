import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.OilfieldsRegulationAndDevelopmentAct1948
import IndiaLaw.Corpus.A.PetroleumAndNaturalGasRegulatoryBoardAct2006

namespace IndiaLaw.Corpus.R.OilfieldsRegulationAndDevelopmentAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.OilfieldsRegulationAndDevelopmentAct1948.index, IndiaLaw.Corpus.A.PetroleumAndNaturalGasRegulatoryBoardAct2006.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"oilfields-regulation-and-development-act-1948", "7", "(1)"⟩, ⟨"oilfields-regulation-and-development-act-1948", "6", "(2)(c)"⟩, "clause (c) of sub-section (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.OilfieldsRegulationAndDevelopmentAct1948
