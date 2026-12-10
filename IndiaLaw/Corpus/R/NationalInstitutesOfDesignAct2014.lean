import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalInstitutesOfDesignAct2014
import IndiaLaw.Corpus.A.RightToInformationAct2005

namespace IndiaLaw.Corpus.R.NationalInstitutesOfDesignAct2014
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalInstitutesOfDesignAct2014.index, IndiaLaw.Corpus.A.RightToInformationAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-institutes-of-design-act-2014", "12", "(5)"⟩, ⟨"national-institutes-of-design-act-2014", "11", "(m)"⟩, "clauses (b) and (m) of section 11"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "38", "(2)(b)"⟩, ⟨"national-institutes-of-design-act-2014", "25", ""⟩, "sub-section (1) of section 25"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstitutesOfDesignAct2014
