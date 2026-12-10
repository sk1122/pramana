import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirForceAct1950
import IndiaLaw.Corpus.A.ArmyAct1950
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.MentalHealthcareAct2017
import IndiaLaw.Corpus.A.NavyAct1957
import IndiaLaw.Corpus.A.PrisonersAct1900
import IndiaLaw.Corpus.A.RehabilitationCouncilOfIndiaAct1992

namespace IndiaLaw.Corpus.R.MentalHealthcareAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirForceAct1950.index, IndiaLaw.Corpus.A.ArmyAct1950.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.MentalHealthcareAct2017.index, IndiaLaw.Corpus.A.NavyAct1957.index, IndiaLaw.Corpus.A.PrisonersAct1900.index, IndiaLaw.Corpus.A.RehabilitationCouncilOfIndiaAct1992.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"mental-healthcare-act-2017", "16", ""⟩, ⟨"mental-healthcare-act-2017", "14", "(4)(e)"⟩, "clause (e) of sub-section (4) of section 14"⟩,
  ⟨⟨"mental-healthcare-act-2017", "66", "(18)(a)"⟩, ⟨"mental-healthcare-act-2017", "66", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"mental-healthcare-act-2017", "67", "(4)"⟩, ⟨"mental-healthcare-act-2017", "67", "(3)(b)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (3)"⟩,
  ⟨⟨"mental-healthcare-act-2017", "67", "(4)"⟩, ⟨"mental-healthcare-act-2017", "67", "(3)(c)"⟩, "clause (a) or clause (b) or clause (c) of sub-section (3)"⟩,
  ⟨⟨"mental-healthcare-act-2017", "80", "(2)(a)"⟩, ⟨"mental-healthcare-act-2017", "14", "(4)(d)"⟩, "clause (d) of sub-section (4) of section 14"⟩,
  ⟨⟨"mental-healthcare-act-2017", "121", "(3)(a)"⟩, ⟨"mental-healthcare-act-2017", "2", "(1)(g)(ii)"⟩, "sub-clause (ii) of clause (g) of sub-section (1) of section 2"⟩,
  ⟨⟨"mental-healthcare-act-2017", "121", "(3)(n)"⟩, ⟨"mental-healthcare-act-2017", "74", "(2)(e)"⟩, "clause (e) of sub-section (2) of section 74"⟩,
  ⟨⟨"mental-healthcare-act-2017", "121", "(4)(f)"⟩, ⟨"mental-healthcare-act-2017", "65", "(2)/expl1"⟩, "the Explanation to sub-section (2) of section 65"⟩,
  ⟨⟨"mental-healthcare-act-2017", "122", "(2)(h)"⟩, ⟨"mental-healthcare-act-2017", "65", "(4)(d)"⟩, "clause (d) of sub-section (4) of section 65"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MentalHealthcareAct2017
