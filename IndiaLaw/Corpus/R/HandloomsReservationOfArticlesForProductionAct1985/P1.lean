import IndiaLaw.Corpus.R.HandloomsReservationOfArticlesForProductionAct1985

namespace IndiaLaw.Corpus.R.HandloomsReservationOfArticlesForProductionAct1985
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "2", "(a)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "4", ""⟩, "section 4"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", "(2)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "4", "(2)(c)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "4", "(2)(a)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "4", "(2)(c)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "4", "(2)(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "5", ""⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "6", "(2)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(1)(a)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(2)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(2)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(3)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(5)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(6)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(7)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "8", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "10", ""⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "11", "(a)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "6", ""⟩, "section 6"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "11", "(a)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "7", ""⟩, "section 7"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "12", ""⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "13", "(2)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "15", ""⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "15", ""⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "18", ""⟩, "section 18"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "15", ""⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "19", ""⟩, "section 19"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "17", ""⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"handlooms-reservation-of-articles-for-production-act-1985", "18", "(1)"⟩, ⟨"handlooms-reservation-of-articles-for-production-act-1985", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.HandloomsReservationOfArticlesForProductionAct1985
