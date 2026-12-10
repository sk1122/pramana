import IndiaLaw.Corpus.R.IndianTreasureTroveAct1878

namespace IndiaLaw.Corpus.R.IndianTreasureTroveAct1878
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-treasure-trove-act-1878", "1", ""⟩, ⟨"indian-treasure-trove-act-1878", "1", ""⟩, "section 1"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "5", ""⟩, ⟨"indian-treasure-trove-act-1878", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "6", ""⟩, ⟨"indian-treasure-trove-act-1878", "5", ""⟩, "section 5"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "7", ""⟩, ⟨"indian-treasure-trove-act-1878", "5", ""⟩, "section 5"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "8", ""⟩, ⟨"indian-treasure-trove-act-1878", "7", ""⟩, "section 7"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "9", ""⟩, ⟨"indian-treasure-trove-act-1878", "8", ""⟩, "section 8"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "10", ""⟩, ⟨"indian-treasure-trove-act-1878", "9", ""⟩, "section 9"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "11", ""⟩, ⟨"indian-treasure-trove-act-1878", "5", ""⟩, "section 5"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "12", "(a)"⟩, ⟨"indian-treasure-trove-act-1878", "9", ""⟩, "section 9"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "15", ""⟩, ⟨"indian-treasure-trove-act-1878", "12", ""⟩, "section 12"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "16", ""⟩, ⟨"indian-treasure-trove-act-1878", "9", ""⟩, "section 9"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "20", ""⟩, ⟨"indian-treasure-trove-act-1878", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "21", ""⟩, ⟨"indian-treasure-trove-act-1878", "20", ""⟩, "section 20"⟩,
  ⟨⟨"indian-treasure-trove-act-1878", "21", ""⟩, ⟨"indian-treasure-trove-act-1878", "21", ""⟩, "section 21"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianTreasureTroveAct1878
