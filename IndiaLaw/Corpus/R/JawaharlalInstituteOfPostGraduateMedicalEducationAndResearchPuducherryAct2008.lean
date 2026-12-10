import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.JawaharlalInstituteOfPostGraduateMedicalEducationAndResearchPuducherryAct2008

namespace IndiaLaw.Corpus.R.JawaharlalInstituteOfPostGraduateMedicalEducationAndResearchPuducherryAct2008
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.JawaharlalInstituteOfPostGraduateMedicalEducationAndResearchPuducherryAct2008.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "30", "(1)(c)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "10", "(3)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "30", "(1)(c)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "10", "(4)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "30", "(1)(d)(ii)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "13", "(h)"⟩, "clause (h)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "6", "(2)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "5", "(1)(k)"⟩, "clause (k) of sub-section (1) of section 5"⟩,
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "6", "(5)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "5", "(1)(k)"⟩, "clause (k) of sub-section (1) of section 5"⟩,
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "29", "(2)(a)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "5", "(1)(k)"⟩, "clauses (j) and (k) of sub-section (1) of section 5"⟩,
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "30", "(1)(d)(iv)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "30", "(k)"⟩, "clause (k)"⟩,
  ⟨⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "30", "(1)(d)(v)"⟩, ⟨"jawaharlal-institute-of-post-graduate-medical-education-and-research-puducherry-act-2008", "30", "(l)"⟩, "clause (l)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.JawaharlalInstituteOfPostGraduateMedicalEducationAndResearchPuducherryAct2008
