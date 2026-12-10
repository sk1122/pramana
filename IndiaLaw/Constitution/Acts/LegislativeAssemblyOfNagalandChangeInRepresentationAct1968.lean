import IndiaLaw.Constitution.Index

/-! legislative-assembly-of-nagaland-change-in-representation-act-1968: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"legislative-assembly-of-nagaland-change-in-representation-act-1968", "2", ""⟩, ⟨"coi", "371A", "(2)"⟩, "clause (2) of article 371A"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.LegislativeAssemblyOfNagalandChangeInRepresentationAct1968
