import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021

namespace IndiaLaw.Corpus.R.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "16", "(1)(c)"⟩, ⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "16", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "29", "(1)"⟩, ⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "28", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 28"⟩,
  ⟨⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "29", "(3)"⟩, ⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "28", "(2)(g)"⟩, "clauses (g) and (h) of sub-section (2) of section 28"⟩,
  ⟨⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "29", "(3)"⟩, ⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "28", "(2)(h)"⟩, "clauses (g) and (h) of sub-section (2) of section 28"⟩,
  ⟨⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "38", "(2)(c)"⟩, ⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "30", "(2)(f)"⟩, "clause (f) of sub-section (2) of section 30"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021
