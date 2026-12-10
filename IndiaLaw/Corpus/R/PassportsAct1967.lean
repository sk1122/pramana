import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PassportsAct1967

namespace IndiaLaw.Corpus.R.PassportsAct1967
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PassportsAct1967.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"passports-act-1967", "5", "(3)"⟩, ⟨"passports-act-1967", "5", "(2)(b)"⟩, "clause (b) or clause (c) of sub-section (2)"⟩,
  ⟨⟨"passports-act-1967", "5", "(3)"⟩, ⟨"passports-act-1967", "5", "(2)(c)"⟩, "clause (b) or clause (c) of sub-section (2)"⟩,
  ⟨⟨"passports-act-1967", "6", "(1)"⟩, ⟨"passports-act-1967", "5", "(2)(b)"⟩, "clause (b) or clause (c) of sub-section (2) of section 5"⟩,
  ⟨⟨"passports-act-1967", "6", "(1)"⟩, ⟨"passports-act-1967", "5", "(2)(c)"⟩, "clause (b) or clause (c) of sub-section (2) of section 5"⟩,
  ⟨⟨"passports-act-1967", "6", "(2)"⟩, ⟨"passports-act-1967", "5", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 5"⟩,
  ⟨⟨"passports-act-1967", "10A", "(1)"⟩, ⟨"passports-act-1967", "10", "(3)(c)"⟩, "clause (c) of sub-section (3) of section 10"⟩,
  ⟨⟨"passports-act-1967", "11", "(1)"⟩, ⟨"passports-act-1967", "5", "(2)(b)"⟩, "clause (b) or clause (c) of sub-section (2) of section 5"⟩,
  ⟨⟨"passports-act-1967", "11", "(1)"⟩, ⟨"passports-act-1967", "5", "(2)(c)"⟩, "clause (b) or clause (c) of sub-section (2) of section 5"⟩,
  ⟨⟨"passports-act-1967", "11", "(1)"⟩, ⟨"passports-act-1967", "11", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"passports-act-1967", "24", "(2)(ee)"⟩, ⟨"passports-act-1967", "5", "(1)/expl1"⟩, "the Explanation to sub-section (1) of section 5"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PassportsAct1967
