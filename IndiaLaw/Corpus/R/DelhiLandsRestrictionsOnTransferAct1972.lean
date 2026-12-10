import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiLandsRestrictionsOnTransferAct1972
import IndiaLaw.Corpus.A.RegistrationAct1908

namespace IndiaLaw.Corpus.R.DelhiLandsRestrictionsOnTransferAct1972
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiLandsRestrictionsOnTransferAct1972.index, IndiaLaw.Corpus.A.RegistrationAct1908.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "8", ""⟩, ⟨"registration-act-1908", "8", "(2)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelhiLandsRestrictionsOnTransferAct1972
