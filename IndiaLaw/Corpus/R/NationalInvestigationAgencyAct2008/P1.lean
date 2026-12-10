import IndiaLaw.Corpus.R.NationalInvestigationAgencyAct2008

namespace IndiaLaw.Corpus.R.NationalInvestigationAgencyAct2008
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-investigation-agency-act-2008", "2", "(1)(a)"⟩, ⟨"national-investigation-agency-act-2008", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "2", "(1)(e)"⟩, ⟨"national-investigation-agency-act-2008", "15", ""⟩, "section 15"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "2", "(1)(h)"⟩, ⟨"national-investigation-agency-act-2008", "11", ""⟩, "section 11"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "2", "(1)(h)"⟩, ⟨"national-investigation-agency-act-2008", "22", ""⟩, "section 22"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "7", "(2)"⟩, ⟨"national-investigation-agency-act-2008", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "7", "(6)"⟩, ⟨"national-investigation-agency-act-2008", "7", "(4)"⟩, "sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "7", "(6)"⟩, ⟨"national-investigation-agency-act-2008", "7", "(5)"⟩, "sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "7", "(9)"⟩, ⟨"national-investigation-agency-act-2008", "7", "(8)"⟩, "sub-section (8)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "11", "(8)"⟩, ⟨"national-investigation-agency-act-2008", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "11", "(8)"⟩, ⟨"national-investigation-agency-act-2008", "3", ""⟩, "sections (3), (4), (5), (6) and (7)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "11", "(8)"⟩, ⟨"national-investigation-agency-act-2008", "4", ""⟩, "sections (3), (4), (5), (6) and (7)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "11", "(8)"⟩, ⟨"national-investigation-agency-act-2008", "5", ""⟩, "sections (3), (4), (5), (6) and (7)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "11", "(8)"⟩, ⟨"national-investigation-agency-act-2008", "6", ""⟩, "sections (3), (4), (5), (6) and (7)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "11", "(8)"⟩, ⟨"national-investigation-agency-act-2008", "7", ""⟩, "sections (3), (4), (5), (6) and (7)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "16", "(4)"⟩, ⟨"national-investigation-agency-act-2008", "13", "(2)"⟩, "sub-section (2) of section 13"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "17", "(3)"⟩, ⟨"national-investigation-agency-act-2008", "17", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "17", "(4)"⟩, ⟨"national-investigation-agency-act-2008", "17", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "21", "(2)"⟩, ⟨"national-investigation-agency-act-2008", "21", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "22", "(2)"⟩, ⟨"national-investigation-agency-act-2008", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "22", "(2)(i)"⟩, ⟨"national-investigation-agency-act-2008", "11", ""⟩, "sections 11 and 15"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "22", "(2)(i)"⟩, ⟨"national-investigation-agency-act-2008", "15", ""⟩, "sections 11 and 15"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "22", "(2)(ii)"⟩, ⟨"national-investigation-agency-act-2008", "13", "(1)"⟩, "sub-section (1) of section 13"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "22", "(2)(iii)"⟩, ⟨"national-investigation-agency-act-2008", "13", "(3)"⟩, "sub-section (3) of section 13"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "22", "(3)"⟩, ⟨"national-investigation-agency-act-2008", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "25", "(2)(a)"⟩, ⟨"national-investigation-agency-act-2008", "5", ""⟩, "section 5"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "26", ""⟩, ⟨"national-investigation-agency-act-2008", "2", ""⟩, "section 2"⟩,
  ⟨⟨"national-investigation-agency-act-2008", "26", "(e)"⟩, ⟨"information-technology-act-2000", "66F", ""⟩, "Section 66F of Chapter XI of the Information Technology Act, 2000"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalInvestigationAgencyAct2008
