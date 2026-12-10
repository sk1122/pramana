import IndiaLaw.Corpus.R.MadrasCivilCourtsAct1873

namespace IndiaLaw.Corpus.R.MadrasCivilCourtsAct1873
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"madras-civil-courts-act-1873", "29", "(3)"⟩, ⟨"madras-civil-courts-act-1873", "13", ""⟩, "section 13"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MadrasCivilCourtsAct1873
