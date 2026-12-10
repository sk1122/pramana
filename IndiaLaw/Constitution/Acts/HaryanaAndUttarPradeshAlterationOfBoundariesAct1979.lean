import IndiaLaw.Constitution.Index

/-! haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "5", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", "13", ""⟩, ⟨"coi", "151", "(2)"⟩, "clause (2) of article 151"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979
