import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ActuariesAct2006
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949

namespace IndiaLaw.Corpus.R.ActuariesAct2006
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ActuariesAct2006.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"actuaries-act-2006", "32", ""⟩, ⟨"chartered-accountants-act-1949", "22A", "(1)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"actuaries-act-2006", "2", "(2)(i)"⟩, ⟨"actuaries-act-2006", "2", "(ii)"⟩, "clauses (i), (ii) and (iii)"⟩,
  ⟨⟨"actuaries-act-2006", "2", "(2)(i)"⟩, ⟨"actuaries-act-2006", "2", "(iii)"⟩, "clauses (i), (ii) and (iii)"⟩,
  ⟨⟨"actuaries-act-2006", "12", "(5)"⟩, ⟨"actuaries-act-2006", "12", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"actuaries-act-2006", "14", "(1)"⟩, ⟨"actuaries-act-2006", "14", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"actuaries-act-2006", "18", "(2)"⟩, ⟨"actuaries-act-2006", "12", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 12"⟩,
  ⟨⟨"actuaries-act-2006", "25", ""⟩, ⟨"actuaries-act-2006", "24", "(b)"⟩, "clauses (b), (c), (d) and (e) of section 24"⟩,
  ⟨⟨"actuaries-act-2006", "25", ""⟩, ⟨"actuaries-act-2006", "24", "(c)"⟩, "clauses (b), (c), (d) and (e) of section 24"⟩,
  ⟨⟨"actuaries-act-2006", "25", ""⟩, ⟨"actuaries-act-2006", "24", "(d)"⟩, "clauses (b), (c), (d) and (e) of section 24"⟩,
  ⟨⟨"actuaries-act-2006", "25", ""⟩, ⟨"actuaries-act-2006", "24", "(e)"⟩, "clauses (b), (c), (d) and (e) of section 24"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ActuariesAct2006
