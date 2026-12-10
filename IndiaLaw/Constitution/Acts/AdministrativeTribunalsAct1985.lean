import IndiaLaw.Constitution.Index

/-! administrative-tribunals-act-1985: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.AdministrativeTribunalsAct1985
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"administrative-tribunals-act-1985", "4", "(5)(b)"⟩, ⟨"coi", "323A", ""⟩, "article 323A"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.AdministrativeTribunalsAct1985
