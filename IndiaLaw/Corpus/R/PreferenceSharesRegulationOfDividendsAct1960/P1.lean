import IndiaLaw.Corpus.R.PreferenceSharesRegulationOfDividendsAct1960

namespace IndiaLaw.Corpus.R.PreferenceSharesRegulationOfDividendsAct1960
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "1", "(3)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "1", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(4)(a)(i)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(4)(a)(i)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(5)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(1)"⟩, "sub-section (1), sub-section (3) and sub-section (4)"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(5)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(3)"⟩, "sub-section (1), sub-section (3) and sub-section (4)"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(5)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(4)"⟩, "sub-section (1), sub-section (3) and sub-section (4)"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(6)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "4", ""⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", ""⟩, "section 3"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "4", "(a)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "4", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "4A", "(a)(i)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", "(3)"⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "5", "(2)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "5", "(2)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "4", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "6", ""⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "6", ""⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "4", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "7", "(2)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "1", ""⟩, "section 1"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "9", "(iii)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "5", ""⟩, "section 5"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "9", "(iii)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "6", ""⟩, "Section 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PreferenceSharesRegulationOfDividendsAct1960
