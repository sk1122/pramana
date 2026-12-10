import IndiaLaw.Constitution.Index

/-! punjab-reorganisation-act-1966: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PunjabReorganisationAct1966
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"punjab-reorganisation-act-1966", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "7", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "9", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩,
  ⟨⟨"punjab-reorganisation-act-1966", "26", ""⟩, ⟨"coi", "371", ""⟩, "article 371"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PunjabReorganisationAct1966
