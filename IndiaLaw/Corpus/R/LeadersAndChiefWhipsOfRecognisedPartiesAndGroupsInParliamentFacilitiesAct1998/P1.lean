import IndiaLaw.Corpus.R.LeadersAndChiefWhipsOfRecognisedPartiesAndGroupsInParliamentFacilitiesAct1998

namespace IndiaLaw.Corpus.R.LeadersAndChiefWhipsOfRecognisedPartiesAndGroupsInParliamentFacilitiesAct1998
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998", "3", "(i)"⟩, ⟨"salaries-and-allowances-of-ministers-act-1952", "2", ""⟩, "section 2 of the Salaries and Allowances of Ministers Act, 1952"⟩,
  ⟨⟨"leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998", "3", "(i)"⟩, ⟨"salary-and-allowances-of-leaders-of-opposition-in-parliament-act-1977", "2", ""⟩, "section 2 of the Salary and Allowances of Leaders of Opposition in Parliament Act, 1977"⟩,
  ⟨⟨"leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998", "4", "(2)"⟩, ⟨"leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998", "5", ""⟩, ⟨"leaders-and-chief-whips-of-recognised-parties-and-groups-in-parliament-facilities-act-1998", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LeadersAndChiefWhipsOfRecognisedPartiesAndGroupsInParliamentFacilitiesAct1998
