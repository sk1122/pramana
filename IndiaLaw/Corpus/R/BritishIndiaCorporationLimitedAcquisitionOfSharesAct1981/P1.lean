import IndiaLaw.Corpus.R.BritishIndiaCorporationLimitedAcquisitionOfSharesAct1981

namespace IndiaLaw.Corpus.R.BritishIndiaCorporationLimitedAcquisitionOfSharesAct1981
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "2", "(c)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "6", ""⟩, "section 6"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "2", "(f)(iii)"⟩, ⟨"state-bank-of-india-act-1955", "3", ""⟩, "section 3 of the State Bank of India Act,1955"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "2", "(f)(iv)"⟩, ⟨"life-insurance-corporation-act-1956", "3", ""⟩, "section 3 of the Life Insurance Corporation Act, 1956"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(2)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(3)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(4)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(1)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(4)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", "(2)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "5", "(1)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "3", ""⟩, "section 3"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "5", "(1)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "7", ""⟩, "section 7"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "5", "(2)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "6", "(1)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "5", ""⟩, "section 5"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "7", "(1)(a)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "7", "(1)(a)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "7", "(3)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "9", ""⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "8", ""⟩, "section 8"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "11", "(2)"⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "7", "(3)"⟩, "sub-section (3) of section 7"⟩,
  ⟨⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "15", ""⟩, ⟨"british-india-corporation-limited-acquisition-of-shares-act-1981", "14", ""⟩, "section 14"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BritishIndiaCorporationLimitedAcquisitionOfSharesAct1981
