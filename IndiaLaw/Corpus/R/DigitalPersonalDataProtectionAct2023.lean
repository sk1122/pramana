import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DigitalPersonalDataProtectionAct2023
import IndiaLaw.Corpus.A.DisasterManagementAct2005
import IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016
import IndiaLaw.Corpus.A.RightToInformationAct2005
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.DigitalPersonalDataProtectionAct2023
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DigitalPersonalDataProtectionAct2023.index, IndiaLaw.Corpus.A.DisasterManagementAct2005.index, IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016.index, IndiaLaw.Corpus.A.RightToInformationAct2005.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"digital-personal-data-protection-act-2023", "44", "(1)"⟩, ⟨"digital-personal-data-protection-act-2023", "44", "(3)(c)"⟩, "clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"digital-personal-data-protection-act-2023", "11", "(2)"⟩, ⟨"digital-personal-data-protection-act-2023", "11", "(1)(c)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"digital-personal-data-protection-act-2023", "40", "(2)(k)"⟩, ⟨"digital-personal-data-protection-act-2023", "10", "(2)(c)(i)"⟩, "sub-clause (i) of clause (c) of sub-section (2) of section 10"⟩,
  ⟨⟨"digital-personal-data-protection-act-2023", "40", "(2)(l)"⟩, ⟨"digital-personal-data-protection-act-2023", "10", "(2)(c)(iii)"⟩, "sub-clause (iii) of clause (c) of sub-section (2) of section 10"⟩,
  ⟨⟨"digital-personal-data-protection-act-2023", "40", "(2)(q)"⟩, ⟨"digital-personal-data-protection-act-2023", "17", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 17"⟩,
  ⟨⟨"digital-personal-data-protection-act-2023", "40", "(2)(w)"⟩, ⟨"digital-personal-data-protection-act-2023", "28", "(7)(d)"⟩, "clause (d) of sub-section (7) of section 28"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.DigitalPersonalDataProtectionAct2023
