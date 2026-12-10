import IndiaLaw.Constitution.Index

/-! manipur-municipalities-act-1994: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ManipurMunicipalitiesAct1994
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"manipur-municipalities-act-1994", "2", "(53)"⟩, ⟨"coi", "341", ""⟩, "article 341"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "2", "(54)"⟩, ⟨"coi", "342", ""⟩, "article 342"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "17", "(1)/expl1"⟩, ⟨"coi", "366", "(24)"⟩, "clauses (24) and (25) of article 366"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "17", "(1)/expl1"⟩, ⟨"coi", "366", "(25)"⟩, "clauses (24) and (25) of article 366"⟩,
  ⟨⟨"manipur-municipalities-act-1994", "17", "(3)"⟩, ⟨"coi", "334", ""⟩, "article 334"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ManipurMunicipalitiesAct1994
