import IndiaLaw.Corpus.R.AligarhMuslimUniversityAct1920

namespace IndiaLaw.Corpus.R.AligarhMuslimUniversityAct1920
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"aligarh-muslim-university-act-1920", "16", "(2B)"⟩, ⟨"aligarh-muslim-university-act-1920", "16", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "19", "(1)"⟩, ⟨"aligarh-muslim-university-act-1920", "13", ""⟩, "section 13"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "22", "(1)"⟩, ⟨"aligarh-muslim-university-act-1920", "20A", ""⟩, "Sections 20A and 20B"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "28", "(2)"⟩, ⟨"aligarh-muslim-university-act-1920", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "28", "(4)"⟩, ⟨"aligarh-muslim-university-act-1920", "28", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "29", "(1)(l)"⟩, ⟨"aligarh-muslim-university-act-1920", "12", ""⟩, "section 12"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "29", "(2)(i)"⟩, ⟨"aligarh-muslim-university-act-1920", "29", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "29", "(3)"⟩, ⟨"aligarh-muslim-university-act-1920", "29", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "36", "(1)"⟩, ⟨"aligarh-muslim-university-act-1920", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "36", "(2)"⟩, ⟨"aligarh-muslim-university-act-1920", "2", ""⟩, "section 2 thereof"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "36A", "(2)"⟩, ⟨"aligarh-muslim-university-act-1920", "36", "(2)"⟩, "sub-section (2) of section 36"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "39", ""⟩, ⟨"aligarh-muslim-university-act-1920", "1", ""⟩, "section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AligarhMuslimUniversityAct1920
