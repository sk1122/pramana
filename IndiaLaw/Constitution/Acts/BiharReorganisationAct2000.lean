import IndiaLaw.Constitution.Index

/-! bihar-reorganisation-act-2000: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.BiharReorganisationAct2000
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"bihar-reorganisation-act-2000", "5", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"bihar-reorganisation-act-2000", "7", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩,
  ⟨⟨"bihar-reorganisation-act-2000", "40", ""⟩, ⟨"coi", "280", ""⟩, "article 280"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.BiharReorganisationAct2000
