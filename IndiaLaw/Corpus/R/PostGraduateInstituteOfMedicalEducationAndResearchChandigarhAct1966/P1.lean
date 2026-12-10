import IndiaLaw.Corpus.R.PostGraduateInstituteOfMedicalEducationAndResearchChandigarhAct1966

namespace IndiaLaw.Corpus.R.PostGraduateInstituteOfMedicalEducationAndResearchChandigarhAct1966
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "3", "(a)"⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "16", ""⟩, "section 16"⟩,
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "13", ""⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "12", ""⟩, "section 12"⟩,
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "13", "(k)"⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "12", ""⟩, "section 12"⟩,
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "13", "(o)"⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "12", ""⟩, "section 12"⟩,
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "16", "(3)"⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "13", ""⟩, "section 13"⟩,
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "31", "(2)(a)"⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "5", "(f)"⟩, "clause (f) of section 5"⟩,
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "31", "(2)(b)"⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "10", "(5)"⟩, "sub-section (5) of section 10"⟩,
  ⟨⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "32", "(2)"⟩, ⟨"post-graduate-institute-of-medical-education-and-research-chandigarh-act-1966", "32", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PostGraduateInstituteOfMedicalEducationAndResearchChandigarhAct1966
