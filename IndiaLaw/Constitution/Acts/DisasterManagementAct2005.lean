import IndiaLaw.Constitution.Index

/-! disaster-management-act-2005: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.DisasterManagementAct2005
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"disaster-management-act-2005", "2", "/expl2(s)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩,
  ⟨⟨"disaster-management-act-2005", "25", "(2)/proviso"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

/-- As worded, "clause (c) of article 243Q" names a place that does not exist; only clause so labelled: (c) read as (1)(c), which does. -/
theorem wrong_level_0 :
    (Corpus.Ref.resolves ix ⟨⟨"disaster-management-act-2005", "41A", "(6)/expl1"⟩, ⟨"coi", "243Q", "(c)"⟩, "clause (c) of article 243Q"⟩, Corpus.Ref.resolves ix ⟨⟨"disaster-management-act-2005", "41A", "(6)/expl1"⟩, ⟨"coi", "243Q", "(1)(c)"⟩, "clause (c) of article 243Q"⟩) = (false, true) := by decide +kernel

end IndiaLaw.Constitution.Acts.DisasterManagementAct2005
