import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.SocietiesRegistrationAct1860

namespace IndiaLaw.Corpus.R.SocietiesRegistrationAct1860
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.SocietiesRegistrationAct1860.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"societies-registration-act-1860", "7", "(2)"⟩, ⟨"societies-registration-act-1860", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"societies-registration-act-1860", "8", "(2)"⟩, ⟨"societies-registration-act-1860", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"societies-registration-act-1860", "12C", "(3)"⟩, ⟨"societies-registration-act-1860", "12", "(3)"⟩, "sub-section (3) of section 12"⟩,
  ⟨⟨"societies-registration-act-1860", "12C", "(3)"⟩, ⟨"societies-registration-act-1860", "12", "(2)"⟩, "sub-section (2) of the said section"⟩,
  ⟨⟨"societies-registration-act-1860", "12C", "(3)"⟩, ⟨"societies-registration-act-1860", "12A", ""⟩, "section 12A"⟩,
  ⟨⟨"societies-registration-act-1860", "12C", "(1)(a)"⟩, ⟨"societies-registration-act-1860", "12", "(4)"⟩, "sub-section (4) of section 12"⟩,
  ⟨⟨"societies-registration-act-1860", "12C", "(1)(a)(i)"⟩, ⟨"societies-registration-act-1860", "3A", ""⟩, "section 3A"⟩,
  ⟨⟨"societies-registration-act-1860", "12C", "(4)"⟩, ⟨"societies-registration-act-1860", "3A", ""⟩, "section 3A"⟩,
  ⟨⟨"societies-registration-act-1860", "23", "(1)"⟩, ⟨"societies-registration-act-1860", "22", ""⟩, "section 22"⟩,
  ⟨⟨"societies-registration-act-1860", "26", "(a)"⟩, ⟨"societies-registration-act-1860", "22", ""⟩, "section 22"⟩,
  ⟨⟨"societies-registration-act-1860", "32", "(2)(f)"⟩, ⟨"societies-registration-act-1860", "16A", ""⟩, "section 16A"⟩,
  ⟨⟨"societies-registration-act-1860", "32", "(1)"⟩, ⟨"societies-registration-act-1860", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"societies-registration-act-1860", "32", "(2)"⟩, ⟨"societies-registration-act-1860", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"societies-registration-act-1860", "33", "(1)"⟩, ⟨"societies-registration-act-1860", "22", ""⟩, "section 22"⟩,
  ⟨⟨"societies-registration-act-1860", "36", "(a)"⟩, ⟨"societies-registration-act-1860", "22", ""⟩, "section 22"⟩,
  ⟨⟨"societies-registration-act-1860", "40", "(2)(i)"⟩, ⟨"societies-registration-act-1860", "2S", ""⟩, "section 2S"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 12 := by decide +kernel

end IndiaLaw.Corpus.R.SocietiesRegistrationAct1860
