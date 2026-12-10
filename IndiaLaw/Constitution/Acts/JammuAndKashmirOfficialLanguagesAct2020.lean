import IndiaLaw.Constitution.Index

/-! jammu-and-kashmir-official-languages-act-2020: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.JammuAndKashmirOfficialLanguagesAct2020
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"jammu-and-kashmir-official-languages-act-2020", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.JammuAndKashmirOfficialLanguagesAct2020
