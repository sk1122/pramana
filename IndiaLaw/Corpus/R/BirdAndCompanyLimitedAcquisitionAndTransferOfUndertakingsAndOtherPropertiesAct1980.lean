import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BirdAndCompanyLimitedAcquisitionAndTransferOfUndertakingsAndOtherPropertiesAct1980

namespace IndiaLaw.Corpus.R.BirdAndCompanyLimitedAcquisitionAndTransferOfUndertakingsAndOtherPropertiesAct1980
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BirdAndCompanyLimitedAcquisitionAndTransferOfUndertakingsAndOtherPropertiesAct1980.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"bird-and-company-limited-acquisition-and-transfer-of-undertakings-and-other-properties-act-1980", "8", "(3)"⟩, ⟨"bird-and-company-limited-acquisition-and-transfer-of-undertakings-and-other-properties-act-1980", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bird-and-company-limited-acquisition-and-transfer-of-undertakings-and-other-properties-act-1980", "8", "(4)"⟩, ⟨"bird-and-company-limited-acquisition-and-transfer-of-undertakings-and-other-properties-act-1980", "4", "(1)"⟩, "sub-section (1) and sub-section (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BirdAndCompanyLimitedAcquisitionAndTransferOfUndertakingsAndOtherPropertiesAct1980
