import IndiaLaw.Constitution.Index

/-! readjustment-of-representation-of-scheduled-tribes-in-assembly-constituencies-of-the-state-of-goa-ac: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ReadjustmentOfRepresentationOfScheduledTribesInAssemblyConstituenciesOfTheStateOfGoaAc
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"readjustment-of-representation-of-scheduled-tribes-in-assembly-constituencies-of-the-state-of-goa-ac", "2", "(b)"⟩, ⟨"coi", "324", ""⟩, "article 324"⟩,
  ⟨⟨"readjustment-of-representation-of-scheduled-tribes-in-assembly-constituencies-of-the-state-of-goa-ac", "2", "(f)"⟩, ⟨"coi", "342", ""⟩, "article 342"⟩,
  ⟨⟨"readjustment-of-representation-of-scheduled-tribes-in-assembly-constituencies-of-the-state-of-goa-ac", "4", "(1)"⟩, ⟨"coi", "170", ""⟩, "articles 170 and 332"⟩,
  ⟨⟨"readjustment-of-representation-of-scheduled-tribes-in-assembly-constituencies-of-the-state-of-goa-ac", "4", "(1)"⟩, ⟨"coi", "332", ""⟩, "articles 170 and 332"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ReadjustmentOfRepresentationOfScheduledTribesInAssemblyConstituenciesOfTheStateOfGoaAc
