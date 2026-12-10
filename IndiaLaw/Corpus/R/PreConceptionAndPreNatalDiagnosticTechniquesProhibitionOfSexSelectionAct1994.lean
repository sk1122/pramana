import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994

namespace IndiaLaw.Corpus.R.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", ""⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", ""⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", "(v)"⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "5", "(1)"⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "3", "(2)"⟩, "clause (2) of section 3"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "23", "(3)"⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "24", ""⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "28", "(3)"⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "28", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "32", "(2)(i)"⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "3", "(2)"⟩, "clause (2) of section 3"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "32", "(2)(ia)"⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "4", "(3)"⟩, "sub-section (3) of section 4"⟩,
  ⟨⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "32", "(2)(ivc)"⟩, ⟨"pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", "17A", "(d)"⟩, "clause (d) of section 17A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994
