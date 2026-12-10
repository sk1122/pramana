import IndiaLaw.Corpus.R.NationalCadetCorpsAct1948

namespace IndiaLaw.Corpus.R.NationalCadetCorpsAct1948
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-cadet-corps-act-1948", "12", "(2)"⟩, ⟨"national-cadet-corps-act-1948", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-cadet-corps-act-1948", "13", "(2)(b)"⟩, ⟨"national-cadet-corps-act-1948", "7", ""⟩, "section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalCadetCorpsAct1948
