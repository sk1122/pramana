import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RevenueRecoveryAct1890

namespace IndiaLaw.Corpus.R.RevenueRecoveryAct1890
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RevenueRecoveryAct1890.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"revenue-recovery-act-1890", "4", "(3)"⟩, ⟨"revenue-recovery-act-1890", "4", "(1)"⟩, "sub-section (I)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RevenueRecoveryAct1890
