import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bsa
import IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013
import IndiaLaw.Corpus.A.UnifiedWaqfManagementEmpowermentEfficiencyAndDevelopmentAct1995

namespace IndiaLaw.Corpus.R.UnifiedWaqfManagementEmpowermentEfficiencyAndDevelopmentAct1995
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bsa.index, IndiaLaw.Corpus.A.RightToFairCompensationAndTransparencyInLandAcquisitionRehabilitationAndResettlementAct2013.index, IndiaLaw.Corpus.A.UnifiedWaqfManagementEmpowermentEfficiencyAndDevelopmentAct1995.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "32", "(3)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "32", "(2)(d)"⟩, "clause (d)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "3", "(c)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "4", "(5)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "4", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "32", "(5)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "32", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "45", "(6)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "47", "(3)"⟩, "sub-sections (2) and (3) of section 47"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(4)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(1)(c)"⟩, "clauses (c) to (i) of sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(4)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(1)(d)"⟩, "clauses (c) to (i) of sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(4)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(1)(e)"⟩, "clauses (c) to (i) of sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(4)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(1)(f)"⟩, "clauses (c) to (i) of sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(4)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(1)(g)"⟩, "clauses (c) to (i) of sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(4)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(1)(h)"⟩, "clauses (c) to (i) of sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(4)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "64", "(1)(i)"⟩, "clauses (c) to (i) of sub-section (1)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "86", "(a)(iii)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "86", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "106", "(2)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "14", "(7)"⟩, "sub-section (7) of section 14"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "108B", "(2)(a)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "108B", "(ka)"⟩, "clause (ka)"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "108B", "(2)(a)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "3", "(r)(iv)"⟩, "sub-clause (iv) of clause (r), of section 3"⟩,
  ⟨⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "108B", "(2)(g)"⟩, ⟨"unified-waqf-management-empowerment-efficiency-and-development-act-1995", "46", "(2)"⟩, "sub-section (2) of section 46"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.UnifiedWaqfManagementEmpowermentEfficiencyAndDevelopmentAct1995
