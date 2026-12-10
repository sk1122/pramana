import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdvocatesAct1961
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.EssentialCommoditiesAct1955
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.RailwayClaimsTribunalAct1987
import IndiaLaw.Corpus.A.RailwayProtectionForceAct1957
import IndiaLaw.Corpus.A.RailwaysAct1989

namespace IndiaLaw.Corpus.R.RailwaysAct1989
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdvocatesAct1961.index, IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.EssentialCommoditiesAct1955.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.RailwayClaimsTribunalAct1987.index, IndiaLaw.Corpus.A.RailwayProtectionForceAct1957.index, IndiaLaw.Corpus.A.RailwaysAct1989.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"railways-act-1989", "20D", "(2)"⟩, ⟨"advocates-act-1961", "2", ""⟩, "clause (i) of sub-section (1) of section 2 of the Advocates Act, 1961"⟩,
  ⟨⟨"railways-act-1989", "44", ""⟩, ⟨"railways-act-1989", "36", "(b)"⟩, "clause (b) or clause (c) of section 36"⟩,
  ⟨⟨"railways-act-1989", "44", ""⟩, ⟨"railways-act-1989", "36", "(c)"⟩, "clause (b) or clause (c) of section 36"⟩,
  ⟨⟨"railways-act-1989", "73", ""⟩, ⟨"railways-act-1989", "73", "(2)"⟩, "sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"railways-act-1989", "73", ""⟩, ⟨"railways-act-1989", "73", "(3)"⟩, "sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"railways-act-1989", "83", "(3)"⟩, ⟨"railways-act-1989", "83", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"railways-act-1989", "84", "(2)(a)"⟩, ⟨"railways-act-1989", "83", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 83"⟩,
  ⟨⟨"railways-act-1989", "88", "(a)"⟩, ⟨"essential-commodities-act-1955", "2", ""⟩, "clause (a) of section 2 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"railways-act-1989", "90", "(4)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "sub-section (3) of section 3 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"railways-act-1989", "90", "(4)(a)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "sub-section (3A) of section 3 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"railways-act-1989", "90", "(4)(b)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "sub-section (3A) of section 3 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"railways-act-1989", "90", "(4)(c)"⟩, ⟨"railways-act-1989", "3", "(3C)/expl1"⟩, "the Explanation to sub-section (3C) of section 3"⟩,
  ⟨⟨"railways-act-1989", "90", "(4)(c)"⟩, ⟨"essential-commodities-act-1955", "3", ""⟩, "sub-section (3A) of section 3 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"railways-act-1989", "90", "(4)(c)"⟩, ⟨"essential-commodities-act-1955", "2", ""⟩, "clause (e) of section 2 of the Essential Commodities Act, 1955"⟩,
  ⟨⟨"railways-act-1989", "92", "(2)(a)"⟩, ⟨"railways-act-1989", "89", "(1)/proviso(e)"⟩, "clause (e) of the first proviso to sub-section (1) of section 89"⟩,
  ⟨⟨"railways-act-1989", "92", "(2)(e)"⟩, ⟨"railways-act-1989", "90", "(3)/proviso(a)"⟩, "clause (a) of the proviso to sub-section (3) of section 90"⟩,
  ⟨⟨"railways-act-1989", "92", "(2)(e)"⟩, ⟨"railways-act-1989", "92", "(a)(iii)"⟩, "sub-clause (iii) of clause (a)"⟩,
  ⟨⟨"railways-act-1989", "112", "(2)(a)"⟩, ⟨"railways-act-1989", "98", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 98"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 7 := by decide +kernel

end IndiaLaw.Corpus.R.RailwaysAct1989
