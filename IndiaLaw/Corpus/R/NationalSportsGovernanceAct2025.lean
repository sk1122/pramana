import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.Bsa
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.NationalSportsGovernanceAct2025

namespace IndiaLaw.Corpus.R.NationalSportsGovernanceAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.Bsa.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.NationalSportsGovernanceAct2025.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-sports-governance-act-2025", "18", "(1)(d)"⟩, ⟨"national-sports-governance-act-2025", "18", "(e)"⟩, "clauses (c) to (e)"⟩,
  ⟨⟨"national-sports-governance-act-2025", "31", "(2)(i)"⟩, ⟨"national-sports-governance-act-2025", "6", "(j)"⟩, "clause (j) of section 6"⟩,
  ⟨⟨"national-sports-governance-act-2025", "31", "(2)(q)"⟩, ⟨"national-sports-governance-act-2025", "24", "(1)(i)"⟩, "clause (i) of sub-section (1) of section 24"⟩,
  ⟨⟨"national-sports-governance-act-2025", "32", "(2)(c)"⟩, ⟨"national-sports-governance-act-2025", "8", "(3)(d)"⟩, "clause (d) of sub-section (3) of section 8"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalSportsGovernanceAct2025
