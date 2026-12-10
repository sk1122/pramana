import IndiaLaw.Corpus.R.JudgesInquiryAct1968

namespace IndiaLaw.Corpus.R.JudgesInquiryAct1968
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"judges-inquiry-act-1968", "2", "(b)"⟩, ⟨"judges-inquiry-act-1968", "3", ""⟩, "section 3"⟩,
  ⟨⟨"judges-inquiry-act-1968", "3", "(2)"⟩, ⟨"judges-inquiry-act-1968", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"judges-inquiry-act-1968", "3", "(2)(b)"⟩, ⟨"judges-inquiry-act-1968", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"judges-inquiry-act-1968", "3", "(7)"⟩, ⟨"judges-inquiry-act-1968", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"judges-inquiry-act-1968", "3", "(8)"⟩, ⟨"judges-inquiry-act-1968", "3", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"judges-inquiry-act-1968", "4", "(3)"⟩, ⟨"judges-inquiry-act-1968", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"judges-inquiry-act-1968", "6", "(2)"⟩, ⟨"judges-inquiry-act-1968", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"judges-inquiry-act-1968", "7", "(4)"⟩, ⟨"judges-inquiry-act-1968", "7", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.JudgesInquiryAct1968
