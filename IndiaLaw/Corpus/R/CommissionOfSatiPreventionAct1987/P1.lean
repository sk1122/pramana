import IndiaLaw.Corpus.R.CommissionOfSatiPreventionAct1987

namespace IndiaLaw.Corpus.R.CommissionOfSatiPreventionAct1987
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"commission-of-sati-prevention-act-1987", "2", "(1)(d)"⟩, ⟨"commission-of-sati-prevention-act-1987", "9", ""⟩, "section 9"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "6", "(3)"⟩, ⟨"commission-of-sati-prevention-act-1987", "6", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "6", "(3)"⟩, ⟨"commission-of-sati-prevention-act-1987", "6", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "7", "(2)"⟩, ⟨"commission-of-sati-prevention-act-1987", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "7", "(3)"⟩, ⟨"commission-of-sati-prevention-act-1987", "7", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "7", "(3)"⟩, ⟨"commission-of-sati-prevention-act-1987", "7", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "8", "(2)"⟩, ⟨"commission-of-sati-prevention-act-1987", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "13", ""⟩, ⟨"commission-of-sati-prevention-act-1987", "8", ""⟩, "section 8"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "16", ""⟩, ⟨"commission-of-sati-prevention-act-1987", "4", ""⟩, "section 4"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "17", "(3)"⟩, ⟨"commission-of-sati-prevention-act-1987", "17", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "17", "(3)"⟩, ⟨"commission-of-sati-prevention-act-1987", "17", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "18", ""⟩, ⟨"commission-of-sati-prevention-act-1987", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "22", "(2)"⟩, ⟨"commission-of-sati-prevention-act-1987", "22", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"commission-of-sati-prevention-act-1987", "22", "(2)"⟩, ⟨"commission-of-sati-prevention-act-1987", "9", ""⟩, "section 9"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CommissionOfSatiPreventionAct1987
