import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.SemiconductorIntegratedCircuitsLayoutDesignAct2000
import IndiaLaw.Corpus.A.TradeMarksAct1999

namespace IndiaLaw.Corpus.R.SemiconductorIntegratedCircuitsLayoutDesignAct2000
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.SemiconductorIntegratedCircuitsLayoutDesignAct2000.index, IndiaLaw.Corpus.A.TradeMarksAct1999.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"semiconductor-integrated-circuits-layout-design-act-2000", "10", "(2)(a)"⟩, ⟨"semiconductor-integrated-circuits-layout-design-act-2000", "10", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"semiconductor-integrated-circuits-layout-design-act-2000", "55", ""⟩, ⟨"trade-marks-act-1999", "84", "(2)"⟩, "sub-section (2) of section 84 of the Trade Marks Act, 1999"⟩,
  ⟨⟨"semiconductor-integrated-circuits-layout-design-act-2000", "55", ""⟩, ⟨"semiconductor-integrated-circuits-layout-design-act-2000", "84", "(2)"⟩, "sub-section (2) of section 84"⟩,
  ⟨⟨"semiconductor-integrated-circuits-layout-design-act-2000", "96", "(2)(l)"⟩, ⟨"semiconductor-integrated-circuits-layout-design-act-2000", "25", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 25"⟩,
  ⟨⟨"semiconductor-integrated-circuits-layout-design-act-2000", "96", "(2)(zg)"⟩, ⟨"semiconductor-integrated-circuits-layout-design-act-2000", "43", "(2)(d)"⟩, "clause (d) of sub-section (2) of section 43"⟩,
  ⟨⟨"semiconductor-integrated-circuits-layout-design-act-2000", "96", "(2)(zt)"⟩, ⟨"semiconductor-integrated-circuits-layout-design-act-2000", "84", "(b)"⟩, "clause (b) of section 84"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.SemiconductorIntegratedCircuitsLayoutDesignAct2000
