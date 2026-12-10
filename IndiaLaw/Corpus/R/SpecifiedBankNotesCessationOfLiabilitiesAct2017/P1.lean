import IndiaLaw.Corpus.R.SpecifiedBankNotesCessationOfLiabilitiesAct2017

namespace IndiaLaw.Corpus.R.SpecifiedBankNotesCessationOfLiabilitiesAct2017
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "2", "(1)(d)"⟩, ⟨"reserve-bank-of-india-act-1934", "3", ""⟩, "section 3 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "3", ""⟩, ⟨"reserve-bank-of-india-act-1934", "26", "(2)"⟩, "sub-section (2) of section 26 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "3", ""⟩, ⟨"reserve-bank-of-india-act-1934", "26", "(1)"⟩, "sub-section (1) of section 26 of the said Act"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "4", "(1)"⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "3", ""⟩, "section 3"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "4", "(2)"⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "3", ""⟩, "section 3"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "4", "(3)"⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "6", ""⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "7", ""⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "5", ""⟩, "section 5"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "8", "(1)"⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "6", ""⟩, "section 6 or section 7"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "8", "(1)"⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "7", ""⟩, "section 6 or section 7"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "8", "(2)"⟩, ⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "13", "(2)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "34", "(1)"⟩, "sub-section (1) of section 34 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"specified-bank-notes-cessation-of-liabilities-act-2017", "13", "(2)(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "26", "(1)"⟩, "sub-section (1) of section 26 of the Reserve Bank of India Act, 1934"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SpecifiedBankNotesCessationOfLiabilitiesAct2017
