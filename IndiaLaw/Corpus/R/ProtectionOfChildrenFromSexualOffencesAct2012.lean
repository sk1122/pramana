import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.ProtectionOfChildrenFromSexualOffencesAct2012
import IndiaLaw.Corpus.A.ProtectionOfWomenFromDomesticViolenceAct2005

namespace IndiaLaw.Corpus.R.ProtectionOfChildrenFromSexualOffencesAct2012
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.ProtectionOfChildrenFromSexualOffencesAct2012.index, IndiaLaw.Corpus.A.ProtectionOfWomenFromDomesticViolenceAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"protection-of-children-from-sexual-offences-act-2012", "9", "(a)(i)"⟩, ⟨"protection-of-children-from-sexual-offences-act-2012", "9", "(l)"⟩, "clause (l)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ProtectionOfChildrenFromSexualOffencesAct2012
