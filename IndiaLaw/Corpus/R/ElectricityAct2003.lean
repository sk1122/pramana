import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.DamodarValleyCorporationAct1948
import IndiaLaw.Corpus.A.ElectricityAct2003
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.ElectricityAct2003
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.DamodarValleyCorporationAct1948.index, IndiaLaw.Corpus.A.ElectricityAct2003.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"electricity-act-2003", "15", "(6)"⟩, ⟨"electricity-act-2003", "14", "(1)"⟩, "sub-section (1) of section 14"⟩,
  ⟨⟨"electricity-act-2003", "17", "(1)(a)"⟩, ⟨"electricity-act-2003", "17", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"electricity-act-2003", "52", "(1)"⟩, ⟨"electricity-act-2003", "12", "(c)"⟩, "clause (c) of section 12"⟩,
  ⟨⟨"electricity-act-2003", "90", "(2)(e)"⟩, ⟨"electricity-act-2003", "90", "(f)"⟩, "clauses (d), (e) and (f)"⟩,
  ⟨⟨"electricity-act-2003", "112", "(3)(ii)"⟩, ⟨"electricity-act-2003", "113", "(1)(b)(ii)"⟩, "sub-clause (ii) or sub-clause (iii) of clause (b) of sub-section (1) of section 113"⟩,
  ⟨⟨"electricity-act-2003", "112", "(3)(ii)"⟩, ⟨"electricity-act-2003", "113", "(1)(b)(iii)"⟩, "sub-clause (ii) or sub-clause (iii) of clause (b) of sub-section (1) of section 113"⟩,
  ⟨⟨"electricity-act-2003", "138", "(1)(a)"⟩, ⟨"electricity-act-2003", "138", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"electricity-act-2003", "138", "(1)(a)"⟩, ⟨"electricity-act-2003", "138", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"electricity-act-2003", "138", "(1)(a)"⟩, ⟨"electricity-act-2003", "138", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"electricity-act-2003", "151B", ""⟩, ⟨"electricity-act-2003", "139", ""⟩, "sections 135 to 140 or section 150"⟩,
  ⟨⟨"electricity-act-2003", "153", "(1)"⟩, ⟨"electricity-act-2003", "139", ""⟩, "sections 135 to 140 and section 150"⟩,
  ⟨⟨"electricity-act-2003", "154", "(1)"⟩, ⟨"electricity-act-2003", "139", ""⟩, "sections 135 to 140 and section 150"⟩,
  ⟨⟨"electricity-act-2003", "154", "(2)"⟩, ⟨"electricity-act-2003", "139", ""⟩, "sections 135 to 140 and section 150"⟩,
  ⟨⟨"electricity-act-2003", "154", "(3)"⟩, ⟨"electricity-act-2003", "139", ""⟩, "sections 135 to 140 and section 150"⟩,
  ⟨⟨"electricity-act-2003", "154", "(6)(a)"⟩, ⟨"electricity-act-2003", "139", ""⟩, "sections 135 to 139"⟩,
  ⟨⟨"electricity-act-2003", "176", "(2)(f)"⟩, ⟨"electricity-act-2003", "68", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 68"⟩,
  ⟨⟨"electricity-act-2003", "178", "(2)(j)"⟩, ⟨"electricity-act-2003", "38", "(2)(d)(ii)"⟩, "sub-clause (ii) of clause (d) of sub-section (2) of section 38"⟩,
  ⟨⟨"electricity-act-2003", "178", "(2)(k)"⟩, ⟨"electricity-act-2003", "38", "(2)(d)(ii)"⟩, "sub-clause (ii) of clause (d) of sub-section (2) of section 38"⟩,
  ⟨⟨"electricity-act-2003", "178", "(2)(l)"⟩, ⟨"electricity-act-2003", "40", "(c)(ii)"⟩, "sub-clause (ii) of clause (c) of section 40"⟩,
  ⟨⟨"electricity-act-2003", "178", "(2)(m)"⟩, ⟨"electricity-act-2003", "40", "(c)(ii)"⟩, "sub-clause (ii) of clause (c) of section 40"⟩,
  ⟨⟨"electricity-act-2003", "180", "(2)(c)"⟩, ⟨"electricity-act-2003", "68", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 68"⟩,
  ⟨⟨"electricity-act-2003", "181", "(2)(i)"⟩, ⟨"electricity-act-2003", "39", "(2)(d)(ii)"⟩, "sub-clause (ii) of clause (d) of sub-section (2) of section 39"⟩,
  ⟨⟨"electricity-act-2003", "181", "(2)(j)"⟩, ⟨"electricity-act-2003", "39", "(2)(d)(ii)"⟩, "sub-clause (ii) of clause (d) of sub-section (2) of section 39"⟩,
  ⟨⟨"electricity-act-2003", "181", "(2)(k)"⟩, ⟨"electricity-act-2003", "39", "(2)(d)(ii)"⟩, "sub-clause (ii) of clause (d) of sub-section (2) of section 39"⟩,
  ⟨⟨"electricity-act-2003", "181", "(2)(l)"⟩, ⟨"electricity-act-2003", "40", "(c)(ii)"⟩, "sub-clause (ii) of clause (c) of section 40"⟩,
  ⟨⟨"electricity-act-2003", "181", "(2)(m)"⟩, ⟨"electricity-act-2003", "40", "(c)(ii)"⟩, "sub-clause (ii) of clause (c) of section 40"⟩,
  ⟨⟨"electricity-act-2003", "181", "(2)(n)"⟩, ⟨"electricity-act-2003", "40", "(c)(ii)"⟩, "sub-clause (ii) of clause (c) of section 40"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 6 := by decide +kernel

end IndiaLaw.Corpus.R.ElectricityAct2003
