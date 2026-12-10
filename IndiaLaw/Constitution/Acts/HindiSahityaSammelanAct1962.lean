import IndiaLaw.Constitution.Index

/-! hindi-sahitya-sammelan-act-1962: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.HindiSahityaSammelanAct1962
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"hindi-sahitya-sammelan-act-1962", "6", "(a)"⟩, ⟨"coi", "351", ""⟩, "Article 351"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.HindiSahityaSammelanAct1962
