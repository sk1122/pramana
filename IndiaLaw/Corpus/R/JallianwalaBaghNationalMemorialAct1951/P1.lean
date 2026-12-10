import IndiaLaw.Corpus.R.JallianwalaBaghNationalMemorialAct1951

namespace IndiaLaw.Corpus.R.JallianwalaBaghNationalMemorialAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"jallianwala-bagh-national-memorial-act-1951", "9", "(3)"⟩, ⟨"jallianwala-bagh-national-memorial-act-1951", "9", "(2)(e)"⟩, "clauses (e) and (f) of sub-section (2)"⟩,
  ⟨⟨"jallianwala-bagh-national-memorial-act-1951", "9", "(3)"⟩, ⟨"jallianwala-bagh-national-memorial-act-1951", "9", "(2)(f)"⟩, "clauses (e) and (f) of sub-section (2)"⟩,
  ⟨⟨"jallianwala-bagh-national-memorial-act-1951", "10A", ""⟩, ⟨"jallianwala-bagh-national-memorial-act-1951", "6", ""⟩, "section 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.JallianwalaBaghNationalMemorialAct1951
