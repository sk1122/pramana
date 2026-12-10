import IndiaLaw.Constitution.Index

/-! uttar-pradesh-reorganisation-act-2000: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.UttarPradeshReorganisationAct2000
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"uttar-pradesh-reorganisation-act-2000", "5", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"uttar-pradesh-reorganisation-act-2000", "7", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.UttarPradeshReorganisationAct2000
