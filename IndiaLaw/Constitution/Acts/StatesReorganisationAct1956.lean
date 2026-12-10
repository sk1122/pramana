import IndiaLaw.Constitution.Index

/-! states-reorganisation-act-1956: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.StatesReorganisationAct1956
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"states-reorganisation-act-1956", "2", "(g)"⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"states-reorganisation-act-1956", "12", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"states-reorganisation-act-1956", "23", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.StatesReorganisationAct1956
