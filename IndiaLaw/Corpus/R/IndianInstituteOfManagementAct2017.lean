import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianInstituteOfManagementAct2017
import IndiaLaw.Corpus.A.RightToInformationAct2005

namespace IndiaLaw.Corpus.R.IndianInstituteOfManagementAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianInstituteOfManagementAct2017.index, IndiaLaw.Corpus.A.RightToInformationAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-institute-of-management-act-2017", "34", "(2)(aa)"⟩, ⟨"indian-institute-of-management-act-2017", "11", "(2)(w)"⟩, "clause (w) of sub-section (2) of section 11"⟩,
  ⟨⟨"indian-institute-of-management-act-2017", "35", "(2)(w)"⟩, ⟨"indian-institute-of-management-act-2017", "21", "(2)"⟩, "sub-section (2) of section 21"⟩,
  ⟨⟨"indian-institute-of-management-act-2017", "35", "(2)(x)"⟩, ⟨"indian-institute-of-management-act-2017", "21", "(4)"⟩, "sub-section (4) of section 21"⟩,
  ⟨⟨"indian-institute-of-management-act-2017", "39", "(2)(f)"⟩, ⟨"indian-institute-of-management-act-2017", "39", "(10)"⟩, "clauses 10 and 11"⟩,
  ⟨⟨"indian-institute-of-management-act-2017", "39", "(2)(f)"⟩, ⟨"indian-institute-of-management-act-2017", "39", "(11)"⟩, "clauses 10 and 11"⟩,
  ⟨⟨"indian-institute-of-management-act-2017", "39", "(2)(g)"⟩, ⟨"indian-institute-of-management-act-2017", "39", "(15)"⟩, "clause 15"⟩,
  ⟨⟨"indian-institute-of-management-act-2017", "39", "(2)(h)"⟩, ⟨"indian-institute-of-management-act-2017", "39", "(16)"⟩, "clause 16"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianInstituteOfManagementAct2017
