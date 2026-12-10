import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AtomicEnergyAct1962
import IndiaLaw.Corpus.A.CivilLiabilityForNuclearDamageAct2010
import IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976

namespace IndiaLaw.Corpus.R.CivilLiabilityForNuclearDamageAct2010
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AtomicEnergyAct1962.index, IndiaLaw.Corpus.A.CivilLiabilityForNuclearDamageAct2010.index, IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(g)(iii)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(ii)"⟩, "sub-clauses (i) or (ii)"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(g)(iv)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(g)(v)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(g)(vii)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(ii)"⟩, "sub-clauses (i) to (v) and (vii)"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(o)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "2", "(g)(ii)"⟩, "sub-clauses (i) to (v) and (vii) of clause (g)"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "7", "(1)(b)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "5", "(1)(i)"⟩, "clauses (i) and (ii) of sub-section (1) of section 5"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "7", "(1)(b)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "5", "(1)(ii)"⟩, "clauses (i) and (ii) of sub-section (1) of section 5"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "7", "(2)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "7", "(1)(c)"⟩, "clause (a) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "24", "(2)(a)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "24", "(d)"⟩, "clause (d) or clause (e)"⟩,
  ⟨⟨"civil-liability-for-nuclear-damage-act-2010", "24", "(2)(a)"⟩, ⟨"civil-liability-for-nuclear-damage-act-2010", "24", "(e)"⟩, "clause (d) or clause (e)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CivilLiabilityForNuclearDamageAct2010
