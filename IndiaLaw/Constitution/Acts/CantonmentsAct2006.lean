import IndiaLaw.Constitution.Index

/-! cantonments-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CantonmentsAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"cantonments-act-2006", "10", "(2)"⟩, ⟨"coi", "243P", "(e)"⟩, "clause (e) of article 243P"⟩,
  ⟨⟨"cantonments-act-2006", "66", "(2)/proviso#2"⟩, ⟨"coi", "276", "(2)"⟩, "clause (2) of article 276"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CantonmentsAct2006
