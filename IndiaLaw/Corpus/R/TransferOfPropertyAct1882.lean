import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.TransferOfPropertyAct1882
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"transfer-of-property-act-1882", "77", ""⟩, ⟨"transfer-of-property-act-1882", "76", "(b)"⟩, "clauses (b), (d), (g) and (h)"⟩,
  ⟨⟨"transfer-of-property-act-1882", "112", ""⟩, ⟨"transfer-of-property-act-1882", "111", "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"transfer-of-property-act-1882", "113", ""⟩, ⟨"transfer-of-property-act-1882", "111", "(h)"⟩, "clause (h)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"transfer-of-property-act-1882", "63A", "(1)"⟩, ⟨"transfer-of-property-act-1882", "63A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"transfer-of-property-act-1882", "65A", "(1)"⟩, ⟨"transfer-of-property-act-1882", "65A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"transfer-of-property-act-1882", "65A", "(3)"⟩, ⟨"transfer-of-property-act-1882", "65A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"transfer-of-property-act-1882", "77", ""⟩, ⟨"transfer-of-property-act-1882", "77", "(d)"⟩, "clauses (b), (d), (g) and (h)"⟩,
  ⟨⟨"transfer-of-property-act-1882", "77", ""⟩, ⟨"transfer-of-property-act-1882", "77", "(g)"⟩, "clauses (b), (d), (g) and (h)"⟩,
  ⟨⟨"transfer-of-property-act-1882", "77", ""⟩, ⟨"transfer-of-property-act-1882", "77", "(h)"⟩, "clauses (b), (d), (g) and (h)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TransferOfPropertyAct1882
