import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985

namespace IndiaLaw.Corpus.R.NarcoticDrugsAndPsychotropicSubstancesAct1985
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(a)(xxix)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(iva)(v)"⟩, "clauses (v), (vi), (xv) and (xvi)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(a)(xxix)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(c)(vi)"⟩, "clauses (v), (vi), (xv) and (xvi)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(a)(xxix)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(b)(xv)"⟩, "clauses (v), (vi), (xv) and (xvi)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68B", "(i)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68F", "(2)"⟩, "sub-clause (2), sub-clause (3), sub-clause (4) or sub-clause (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "20", "(a)(i)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "20", "(b)"⟩, "sub-clause (b)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "27A", ""⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(viiib)(i)"⟩, "sub-clauses (i) to (v) of clause (viiib) of section 2"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "27A", ""⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(viiib)(ii)"⟩, "sub-clauses (i) to (v) of clause (viiib) of section 2"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "27A", ""⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(viiib)(iii)"⟩, "sub-clauses (i) to (v) of clause (viiib) of section 2"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "27A", ""⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(viiib)(iv)"⟩, "sub-clauses (i) to (v) of clause (viiib) of section 2"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "27A", ""⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(viiib)(v)"⟩, "sub-clauses (i) to (v) of clause (viiib) of section 2"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68B", "(i)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68B", "(3)"⟩, "sub-clause (2), sub-clause (3), sub-clause (4) or sub-clause (5)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68B", "(i)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68B", "(4)"⟩, "sub-clause (2), sub-clause (3), sub-clause (4) or sub-clause (5)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68B", "(i)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68B", "(5)"⟩, "sub-clause (2), sub-clause (3), sub-clause (4) or sub-clause (5)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "76", "(2)(a)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "76", "(v)"⟩, "clauses (v), (vi)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "76", "(2)(a)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "76", "(vi)"⟩, "clauses (v), (vi)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "76", "(2)(d)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "66", "(ii)"⟩, "clause (ii) of section 66"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "76", "(2)(dc)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "68", "(6)"⟩, "sub-section (6) of section 68"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "77", ""⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "77", "(viia)"⟩, "clause (viia), clause (xi)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "77", ""⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "77", "(xi)"⟩, "clause (viia), clause (xi)"⟩,
  ⟨⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "83", "(2)"⟩, ⟨"narcotic-drugs-and-psychotropic-substances-act-1985", "2", "(xxiii)"⟩, "clause (xxiii) of Section 2"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NarcoticDrugsAndPsychotropicSubstancesAct1985
