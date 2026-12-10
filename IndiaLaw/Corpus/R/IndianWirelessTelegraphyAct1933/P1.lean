import IndiaLaw.Corpus.R.IndianWirelessTelegraphyAct1933

namespace IndiaLaw.Corpus.R.IndianWirelessTelegraphyAct1933
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-wireless-telegraphy-act-1933", "2", "(2)"⟩, ⟨"indian-wireless-telegraphy-act-1933", "10", ""⟩, "section 10"⟩,
  ⟨⟨"indian-wireless-telegraphy-act-1933", "2", "(3)"⟩, ⟨"indian-wireless-telegraphy-act-1933", "10", ""⟩, "section 10"⟩,
  ⟨⟨"indian-wireless-telegraphy-act-1933", "3", ""⟩, ⟨"indian-wireless-telegraphy-act-1933", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indian-wireless-telegraphy-act-1933", "9", "(1)"⟩, ⟨"indian-wireless-telegraphy-act-1933", "3", ""⟩, "section 3"⟩,
  ⟨⟨"indian-wireless-telegraphy-act-1933", "9", "(1A)"⟩, ⟨"indian-wireless-telegraphy-act-1933", "3", ""⟩, "section 3"⟩,
  ⟨⟨"indian-wireless-telegraphy-act-1933", "10", "(2)(ii)"⟩, ⟨"indian-wireless-telegraphy-act-1933", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianWirelessTelegraphyAct1933
