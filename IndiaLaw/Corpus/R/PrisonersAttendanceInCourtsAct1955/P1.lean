import IndiaLaw.Corpus.R.PrisonersAttendanceInCourtsAct1955

namespace IndiaLaw.Corpus.R.PrisonersAttendanceInCourtsAct1955
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "3", "(4)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "4", "(1)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "4", "(1)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "4", "(2)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "5", ""⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "6", ""⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "7", "(a)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "6", ""⟩, "section 6"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "7", "(a)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "4", ""⟩, "section 4"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "7", "(a)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", "(3)"⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "9", "(2)(a)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "9", "(2)(c)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", ""⟩, "section 3"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "10", "(2)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"prisoners-attendance-in-courts-act-1955", "10", "(2)"⟩, ⟨"prisoners-attendance-in-courts-act-1955", "3", "(2)"⟩, "sub-section (2) of section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PrisonersAttendanceInCourtsAct1955
