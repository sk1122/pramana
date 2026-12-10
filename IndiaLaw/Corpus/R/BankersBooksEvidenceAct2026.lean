import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankersBooksEvidenceAct2026
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.BankersBooksEvidenceAct2026
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankersBooksEvidenceAct2026.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bankers-books-evidence-act-2026", "3", "(2)"⟩, ⟨"bankers-books-evidence-act-2026", "2", "(1)(c)(ii)"⟩, "sub-clause (ii) of clause (c) of sub-section (1) of section 2"⟩,
  ⟨⟨"bankers-books-evidence-act-2026", "3", "(2)(a)"⟩, ⟨"bankers-books-evidence-act-2026", "7", "(2)(b)"⟩, "clauses (a) to (e) of sub-section (2) of section 7"⟩,
  ⟨⟨"bankers-books-evidence-act-2026", "3", "(2)(a)"⟩, ⟨"bankers-books-evidence-act-2026", "7", "(2)(c)"⟩, "clauses (a) to (e) of sub-section (2) of section 7"⟩,
  ⟨⟨"bankers-books-evidence-act-2026", "3", "(2)(a)"⟩, ⟨"bankers-books-evidence-act-2026", "7", "(2)(d)"⟩, "clauses (a) to (e) of sub-section (2) of section 7"⟩,
  ⟨⟨"bankers-books-evidence-act-2026", "3", "(2)(a)"⟩, ⟨"bankers-books-evidence-act-2026", "7", "(2)(e)"⟩, "clauses (a) to (e) of sub-section (2) of section 7"⟩,
  ⟨⟨"bankers-books-evidence-act-2026", "11", "(1)"⟩, ⟨"bankers-books-evidence-act-2026", "2", "(1)(f)(iii)"⟩, "sub-clause (iii) of clause (f) of sub-section (1) of section 2"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BankersBooksEvidenceAct2026
