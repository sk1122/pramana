import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DockWorkersRegulationOfEmploymentAct1948
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DockWorkersRegulationOfEmploymentAct1948.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(1)(a)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentAct1948
