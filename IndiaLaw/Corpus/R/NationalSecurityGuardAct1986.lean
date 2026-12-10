import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalSecurityGuardAct1986

namespace IndiaLaw.Corpus.R.NationalSecurityGuardAct1986
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalSecurityGuardAct1986.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-security-guard-act-1986", "52", "(2)"⟩, ⟨"national-security-guard-act-1986", "51", "(1)(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "52", "(2)"⟩, ⟨"national-security-guard-act-1986", "51", "(1)(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "52", "(2)"⟩, ⟨"national-security-guard-act-1986", "51", "(1)(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "52", "(3)"⟩, ⟨"national-security-guard-act-1986", "51", "(1)(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "52", "(3)"⟩, ⟨"national-security-guard-act-1986", "51", "(1)(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "52", "(3)"⟩, ⟨"national-security-guard-act-1986", "51", "(1)(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "99", "(a)"⟩, ⟨"national-security-guard-act-1986", "96", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"national-security-guard-act-1986", "99", "(a)"⟩, ⟨"national-security-guard-act-1986", "96", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-security-guard-act-1986", "12", "(1)(a)"⟩, ⟨"national-security-guard-act-1986", "12", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"national-security-guard-act-1986", "20", "(a)(i)"⟩, ⟨"national-security-guard-act-1986", "20", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "22", "(a)"⟩, ⟨"national-security-guard-act-1986", "22", "(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"national-security-guard-act-1986", "22", "(a)"⟩, ⟨"national-security-guard-act-1986", "22", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"national-security-guard-act-1986", "29", "(a)"⟩, ⟨"national-security-guard-act-1986", "29", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "29", "(a)"⟩, ⟨"national-security-guard-act-1986", "29", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"national-security-guard-act-1986", "90", "(e)"⟩, ⟨"national-security-guard-act-1986", "29", "(b)"⟩, "clauses (a), (b), (c) and (d) of section 29"⟩,
  ⟨⟨"national-security-guard-act-1986", "90", "(e)"⟩, ⟨"national-security-guard-act-1986", "29", "(c)"⟩, "clauses (a), (b), (c) and (d) of section 29"⟩,
  ⟨⟨"national-security-guard-act-1986", "90", "(e)"⟩, ⟨"national-security-guard-act-1986", "29", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 29"⟩,
  ⟨⟨"national-security-guard-act-1986", "99", "(a)"⟩, ⟨"national-security-guard-act-1986", "97", "(b)"⟩, "clause (b) of section 97"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalSecurityGuardAct1986
