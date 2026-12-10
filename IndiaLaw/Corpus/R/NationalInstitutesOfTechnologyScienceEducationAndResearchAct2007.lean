import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "3", "(i)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "30A", ""⟩, "sub-section (1) of section 30A"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "33", "(2)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "30A", ""⟩, "clause (j) of sub-section (2) of section 30A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007
