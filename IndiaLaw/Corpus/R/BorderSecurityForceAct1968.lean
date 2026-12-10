import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BorderSecurityForceAct1968

namespace IndiaLaw.Corpus.R.BorderSecurityForceAct1968
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BorderSecurityForceAct1968.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"border-security-force-act-1968", "54", "(2)"⟩, ⟨"border-security-force-act-1968", "53", "(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(2)"⟩, ⟨"border-security-force-act-1968", "53", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(2)"⟩, ⟨"border-security-force-act-1968", "53", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(3)"⟩, ⟨"border-security-force-act-1968", "53", "(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(3)"⟩, ⟨"border-security-force-act-1968", "53", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(3)"⟩, ⟨"border-security-force-act-1968", "53", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "102", "(a)"⟩, ⟨"border-security-force-act-1968", "99", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"border-security-force-act-1968", "102", "(a)"⟩, ⟨"border-security-force-act-1968", "99", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"border-security-force-act-1968", "13", "(1)(a)"⟩, ⟨"border-security-force-act-1968", "13", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"border-security-force-act-1968", "20", "(a)"⟩, ⟨"border-security-force-act-1968", "20", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "22", "(a)"⟩, ⟨"border-security-force-act-1968", "22", "(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"border-security-force-act-1968", "22", "(a)"⟩, ⟨"border-security-force-act-1968", "22", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"border-security-force-act-1968", "30", "(a)"⟩, ⟨"border-security-force-act-1968", "30", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "30", "(a)"⟩, ⟨"border-security-force-act-1968", "30", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(1)"⟩, ⟨"border-security-force-act-1968", "54", "(c)"⟩, "clause (c) or clause (d)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(1)"⟩, ⟨"border-security-force-act-1968", "54", "(d)"⟩, "clause (c) or clause (d)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(1)"⟩, ⟨"border-security-force-act-1968", "54", "(a)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"border-security-force-act-1968", "54", "(1)"⟩, ⟨"border-security-force-act-1968", "54", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"border-security-force-act-1968", "93", "(5)"⟩, ⟨"border-security-force-act-1968", "30", "(b)"⟩, "clauses (a), (b), (c) and (d) of section 30"⟩,
  ⟨⟨"border-security-force-act-1968", "93", "(5)"⟩, ⟨"border-security-force-act-1968", "30", "(c)"⟩, "clauses (a), (b), (c) and (d) of section 30"⟩,
  ⟨⟨"border-security-force-act-1968", "93", "(5)"⟩, ⟨"border-security-force-act-1968", "30", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 30"⟩,
  ⟨⟨"border-security-force-act-1968", "102", "(a)"⟩, ⟨"border-security-force-act-1968", "100", "(b)"⟩, "clause (b) of section 100"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BorderSecurityForceAct1968
