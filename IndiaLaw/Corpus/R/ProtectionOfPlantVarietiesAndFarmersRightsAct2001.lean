import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ProtectionOfPlantVarietiesAndFarmersRightsAct2001
import IndiaLaw.Corpus.A.SeedsAct1966

namespace IndiaLaw.Corpus.R.ProtectionOfPlantVarietiesAndFarmersRightsAct2001
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ProtectionOfPlantVarietiesAndFarmersRightsAct2001.index, IndiaLaw.Corpus.A.SeedsAct1966.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "2", "(e)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "3", "(5)(a)"⟩, "clause (a) of sub-section (5) of section 3"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "2", "(p)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "3", "(5)(b)"⟩, "clause (b) of sub-section (5) of section 3"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "3", "(10)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "3", "(5)(a)"⟩, "clause (a) of sub-section (5)"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "16", "(1)(a)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "16", "(b)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "16", "(1)(a)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "16", "(c)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "16", "(1)(a)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "16", "(d)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "18", "(1)(h)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "18", "(i)"⟩, "clauses (b) to (i)"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "65", "(2)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "65", "(1)(b)"⟩, "clauses (a) and (b) of sub-section (1)"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "96", "(2)(xi)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "16", "(1)(e)"⟩, "clause (e) of sub-section (1) of section 16"⟩,
  ⟨⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "96", "(2)(xii)"⟩, ⟨"protection-of-plant-varieties-and-farmers-rights-act-2001", "96", "(g)"⟩, "clause (g)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ProtectionOfPlantVarietiesAndFarmersRightsAct2001
