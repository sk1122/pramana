import IndiaLaw.Corpus.R.CommissionsOfInquiryAct1952

namespace IndiaLaw.Corpus.R.CommissionsOfInquiryAct1952
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"commissions-of-inquiry-act-1952", "2", "(b)"⟩, ⟨"commissions-of-inquiry-act-1952", "3", ""⟩, "section 3"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "3", "(4)"⟩, ⟨"commissions-of-inquiry-act-1952", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5", "(1)"⟩, ⟨"commissions-of-inquiry-act-1952", "5", "(2)"⟩, "sub-section (2) or sub-section (3) or sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5", "(1)"⟩, ⟨"commissions-of-inquiry-act-1952", "5", "(3)"⟩, "sub-section (2) or sub-section (3) or sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5", "(1)"⟩, ⟨"commissions-of-inquiry-act-1952", "5", "(4)"⟩, "sub-section (2) or sub-section (3) or sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5", "(1)"⟩, ⟨"commissions-of-inquiry-act-1952", "5", "(5)"⟩, "sub-section (2) or sub-section (3) or sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5A", "(2)"⟩, ⟨"commissions-of-inquiry-act-1952", "5A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5A", "(3)"⟩, ⟨"commissions-of-inquiry-act-1952", "6", ""⟩, "section 6"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5A", "(3)"⟩, ⟨"commissions-of-inquiry-act-1952", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5A", "(4)"⟩, ⟨"commissions-of-inquiry-act-1952", "5A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "5A", "(5)"⟩, ⟨"commissions-of-inquiry-act-1952", "5A", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "7", "(2)"⟩, ⟨"commissions-of-inquiry-act-1952", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "8C", ""⟩, ⟨"commissions-of-inquiry-act-1952", "8B", ""⟩, "section 8B"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "10A", "(2)"⟩, ⟨"commissions-of-inquiry-act-1952", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "10A", "(3)"⟩, ⟨"commissions-of-inquiry-act-1952", "10A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "10A", "(4)"⟩, ⟨"commissions-of-inquiry-act-1952", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "10A", "(5)"⟩, ⟨"commissions-of-inquiry-act-1952", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "10A", "(7)"⟩, ⟨"commissions-of-inquiry-act-1952", "10A", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "11", ""⟩, ⟨"commissions-of-inquiry-act-1952", "3", ""⟩, "section 3"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "11", ""⟩, ⟨"commissions-of-inquiry-act-1952", "1", ""⟩, "section (1) of section 3"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "12", "(2)(cc)"⟩, ⟨"commissions-of-inquiry-act-1952", "5B", ""⟩, "section 5B"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CommissionsOfInquiryAct1952
