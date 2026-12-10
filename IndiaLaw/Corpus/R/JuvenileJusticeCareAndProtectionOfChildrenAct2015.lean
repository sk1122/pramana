import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005
import IndiaLaw.Corpus.A.JuvenileJusticeCareAndProtectionOfChildrenAct2015

namespace IndiaLaw.Corpus.R.JuvenileJusticeCareAndProtectionOfChildrenAct2015
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005.index, IndiaLaw.Corpus.A.JuvenileJusticeCareAndProtectionOfChildrenAct2015.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"juvenile-justice-care-and-protection-of-children-act-2015", "76", "(2)"⟩, ⟨"juvenile-justice-care-and-protection-of-children-act-2015", "2", "(14)(v)"⟩, "sub-clause (v) of clause (14) of section 2"⟩,
  ⟨⟨"juvenile-justice-care-and-protection-of-children-act-2015", "110", "(2)(viii)"⟩, ⟨"juvenile-justice-care-and-protection-of-children-act-2015", "8", "(3)(n)"⟩, "clause (n) of sub-section (3) of section 8"⟩,
  ⟨⟨"juvenile-justice-care-and-protection-of-children-act-2015", "110", "(2)(xiva)(xxi)"⟩, ⟨"juvenile-justice-care-and-protection-of-children-act-2015", "37", "(2)(iii)"⟩, "clause (iii) of sub-section (2) of section 37"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.JuvenileJusticeCareAndProtectionOfChildrenAct2015
