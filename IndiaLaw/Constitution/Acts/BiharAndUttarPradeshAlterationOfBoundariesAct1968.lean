import IndiaLaw.Constitution.Index

/-! bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.BiharAndUttarPradeshAlterationOfBoundariesAct1968
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "4", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", "12", ""⟩, ⟨"coi", "151", "(2)"⟩, "clause (2) of article 151"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.BiharAndUttarPradeshAlterationOfBoundariesAct1968
