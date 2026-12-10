import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.HinduAdoptionsAndMaintenanceAct1956
import IndiaLaw.Corpus.A.HinduMarriageAct1955

namespace IndiaLaw.Corpus.R.HinduMarriageAct1955
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.HinduAdoptionsAndMaintenanceAct1956.index, IndiaLaw.Corpus.A.HinduMarriageAct1955.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"hindu-marriage-act-1955", "12", "(2)(a)"⟩, ⟨"hindu-marriage-act-1955", "12", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"hindu-marriage-act-1955", "12", "(2)(b)"⟩, ⟨"hindu-marriage-act-1955", "12", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"hindu-marriage-act-1955", "13", "(2)(i)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "18", ""⟩, "section 18 of the Hindu Adoptions and Maintenance Act, 1956"⟩,
  ⟨⟨"hindu-marriage-act-1955", "13A", ""⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(ii)"⟩, "clauses (ii), (vi) and (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "13A", ""⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(vi)"⟩, "clauses (ii), (vi) and (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "13A", ""⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(vii)"⟩, "clauses (ii), (vi) and (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "18", ""⟩, ⟨"hindu-marriage-act-1955", "18", "(iii)"⟩, "clauses (iii), (iv)"⟩,
  ⟨⟨"hindu-marriage-act-1955", "18", ""⟩, ⟨"hindu-marriage-act-1955", "18", "(iv)"⟩, "clauses (iii), (iv)"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(1)(a)"⟩, ⟨"hindu-marriage-act-1955", "5", "(ii)(b)"⟩, "sub-clause (a), sub-clause (b) or sub-clause (c) of clause (ii) of section 5"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(1)(a)"⟩, ⟨"hindu-marriage-act-1955", "5", "(ii)(c)"⟩, "sub-clause (a), sub-clause (b) or sub-clause (c) of clause (ii) of section 5"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(2)"⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(ii)"⟩, "clause (ii), clause (iii), clause (iv), clause (v), clause (vi) or clause (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(2)"⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(iii)"⟩, "clause (ii), clause (iii), clause (iv), clause (v), clause (vi) or clause (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(2)"⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(iv)"⟩, "clause (ii), clause (iii), clause (iv), clause (v), clause (vi) or clause (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(2)"⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(v)"⟩, "clause (ii), clause (iii), clause (iv), clause (v), clause (vi) or clause (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(2)"⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(vi)"⟩, "clause (ii), clause (iii), clause (iv), clause (v), clause (vi) or clause (vii) of sub-section (1) of section 13"⟩,
  ⟨⟨"hindu-marriage-act-1955", "23", "(2)"⟩, ⟨"hindu-marriage-act-1955", "13", "(1)(vii)"⟩, "clause (ii), clause (iii), clause (iv), clause (v), clause (vi) or clause (vii) of sub-section (1) of section 13"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.HinduMarriageAct1955
