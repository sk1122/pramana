import IndiaLaw.Corpus.R.AcquisitionOfCertainAreaAtAyodhyaAct1993

namespace IndiaLaw.Corpus.R.AcquisitionOfCertainAreaAtAyodhyaAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "2", "(b)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "7", ""⟩, "section 7"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "2", "(c)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "8", "(2)"⟩, "sub-section (2) of section 8"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "4", "(2)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "4", "(3)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "5", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "5", "(2)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "sections 3, 4, 5 and 7"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "4", ""⟩, "sections 3, 4, 5 and 7"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "5", ""⟩, "sections 3, 4, 5 and 7"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "7", ""⟩, "sections 3, 4, 5 and 7"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(2)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(3)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "4", ""⟩, "sections 4, 5, 7 and 11"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(3)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "5", ""⟩, "sections 4, 5, 7 and 11"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(3)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "7", ""⟩, "sections 4, 5, 7 and 11"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "6", "(3)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "11", ""⟩, "sections 4, 5, 7 and 11"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "7", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "7", "(2)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "8", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "8", "(2)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "13", "(1)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "13", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "13", "(3)"⟩, ⟨"acquisition-of-certain-area-at-ayodhya-act-1993", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AcquisitionOfCertainAreaAtAyodhyaAct1993
