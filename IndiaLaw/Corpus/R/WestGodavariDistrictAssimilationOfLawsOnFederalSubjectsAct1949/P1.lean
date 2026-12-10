import IndiaLaw.Corpus.R.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949

namespace IndiaLaw.Corpus.R.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "2", "(a)"⟩, ⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "4", ""⟩, ⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "4", ""⟩, ⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "3", "(1)"⟩, "sub-section (1) thereof"⟩,
  ⟨⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "4", ""⟩, ⟨"west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949
