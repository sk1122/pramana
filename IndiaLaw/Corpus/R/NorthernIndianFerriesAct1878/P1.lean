import IndiaLaw.Corpus.R.NorthernIndianFerriesAct1878

namespace IndiaLaw.Corpus.R.NorthernIndianFerriesAct1878
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"northern-indian-ferries-act-1878", "5", ""⟩, ⟨"northern-indian-ferries-act-1878", "4", ""⟩, "section 4"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "6", ""⟩, ⟨"northern-indian-ferries-act-1878", "7", ""⟩, "section 7 and section 7A"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "6", ""⟩, ⟨"northern-indian-ferries-act-1878", "7A", ""⟩, "section 7 and section 7A"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "8", ""⟩, ⟨"northern-indian-ferries-act-1878", "7", ""⟩, "section 7 or section 7A"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "8", ""⟩, ⟨"northern-indian-ferries-act-1878", "7A", ""⟩, "section 7 or section 7A"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "12", "(1)(c)"⟩, ⟨"northern-indian-ferries-act-1878", "8", ""⟩, "section 8"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "15", ""⟩, ⟨"northern-indian-ferries-act-1878", "8", ""⟩, "section 8"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "20", ""⟩, ⟨"northern-indian-ferries-act-1878", "15", ""⟩, "section 15"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "20", ""⟩, ⟨"northern-indian-ferries-act-1878", "13", ""⟩, "section 13"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "21", ""⟩, ⟨"northern-indian-ferries-act-1878", "16", ""⟩, "section 16"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "21", ""⟩, ⟨"northern-indian-ferries-act-1878", "12", ""⟩, "section 12"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "23", ""⟩, ⟨"northern-indian-ferries-act-1878", "12", ""⟩, "section 12 or section 19"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "23", ""⟩, ⟨"northern-indian-ferries-act-1878", "19", ""⟩, "section 12 or section 19"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "24", ""⟩, ⟨"northern-indian-ferries-act-1878", "23", ""⟩, "section 23"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "24", ""⟩, ⟨"northern-indian-ferries-act-1878", "21", ""⟩, "section 21 or section 22"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "24", ""⟩, ⟨"northern-indian-ferries-act-1878", "22", ""⟩, "section 21 or section 22"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "26", ""⟩, ⟨"northern-indian-ferries-act-1878", "13", ""⟩, "section 13"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "27", ""⟩, ⟨"northern-indian-ferries-act-1878", "25", ""⟩, "section 25 or section 26"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "27", ""⟩, ⟨"northern-indian-ferries-act-1878", "26", ""⟩, "section 25 or section 26"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "27", ""⟩, ⟨"northern-indian-ferries-act-1878", "17", ""⟩, "section 17"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "29", ""⟩, ⟨"northern-indian-ferries-act-1878", "25", ""⟩, "section 25 or section 28"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "29", ""⟩, ⟨"northern-indian-ferries-act-1878", "28", ""⟩, "section 25 or section 28"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "31", ""⟩, ⟨"northern-indian-ferries-act-1878", "28", ""⟩, "section 28"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "32", ""⟩, ⟨"northern-indian-ferries-act-1878", "11", ""⟩, "section 11"⟩,
  ⟨⟨"northern-indian-ferries-act-1878", "32", ""⟩, ⟨"northern-indian-ferries-act-1878", "24", ""⟩, "section 24"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NorthernIndianFerriesAct1878
