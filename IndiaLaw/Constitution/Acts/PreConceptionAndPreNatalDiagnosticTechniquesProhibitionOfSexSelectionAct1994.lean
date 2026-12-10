import IndiaLaw.Constitution.Index

/-! pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "2", "(r)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994
