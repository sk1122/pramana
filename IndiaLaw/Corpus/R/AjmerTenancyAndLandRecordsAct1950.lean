import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AjmerTenancyAndLandRecordsAct1950

namespace IndiaLaw.Corpus.R.AjmerTenancyAndLandRecordsAct1950
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AjmerTenancyAndLandRecordsAct1950.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(1)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(i)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "178", "(b)"⟩, "clause (b) of section 178"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "9", ""⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "9", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "16", ""⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "22", "(b)"⟩, "clause (b) of section 22"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "16", ""⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "16", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "27", "(4)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "27", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "30", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "28", "(g)"⟩, "clause (g) of section 28"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(5)(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(1)(b)"⟩, "clause (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(5)(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(1)(c)"⟩, "clause (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(5)(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(1)(d)"⟩, "clause (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(5)(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(1)(e)"⟩, "clause (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(5)(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "37", "(b)"⟩, "sub-clause (a) or (b)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "39", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "39", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "39", "(3)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "39", "(1)(b)"⟩, "clause (a) or (b) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "98", "(6)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "98", "(4)(b)"⟩, "clause (a) or (b) of sub-section (4)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(b)"⟩, "clauses (b) to (e) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(c)"⟩, "clauses (b) to (e) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(d)"⟩, "clauses (b) to (e) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(e)"⟩, "clauses (b) to (e) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(2)(i)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(b)"⟩, "clause (b), (c) or (d) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(2)(i)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(c)"⟩, "clause (b), (c) or (d) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(2)(i)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(d)"⟩, "clause (b), (c) or (d) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(2)(i)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(e)"⟩, "clause (e) of that section"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "99", "(3)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "96", "(c)"⟩, "clause (c) of section 96"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "109", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "108", "(ii)"⟩, "clauses (i) to (v) of section 108"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "109", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "108", "(iii)"⟩, "clauses (i) to (v) of section 108"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "109", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "108", "(iv)"⟩, "clauses (i) to (v) of section 108"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "109", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "108", "(v)"⟩, "clauses (i) to (v) of section 108"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(1)(b)"⟩, "clause (a), (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(1)(c)"⟩, "clause (a), (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(1)(d)"⟩, "clause (a), (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(1)(e)"⟩, "clause (a), (b), (c), (d) or (e) of sub-section (1)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "118", "(vi)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "117", "(f)"⟩, "clause (f) of section 117"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "119", "(i)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "119", "(i)(b)"⟩, "sub-clause (a) or (b) of clause (i)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "119", "(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "119", "(i)(c)"⟩, "sub-clause (c) of clause (i)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "133", ""⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "133", "(i)"⟩, "clauses (i) and (ii)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "133", ""⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "133", "(ii)"⟩, "clauses (i) and (ii)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "135", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "132", "(2)(ii)"⟩, "clauses (i) and (ii) of sub-section (2) of section 132"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "136", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "132", "(2)(ii)"⟩, "clause (i) or clause (ii) of sub-section (2) of section 132"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "152", ""⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "161", "(ii)"⟩, "clause (ii) of section 161"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "161", "(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "153", "(b)"⟩, "clauses (b) and (c) of sections 153 and 154"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "161", "(i)(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "153", "(c)"⟩, "clauses (b) and (c) of sections 153 and 154"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(iv)"⟩, "sub-clauses (iv) to (viii) of clause (35) of section 4"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(v)"⟩, "sub-clauses (iv) to (viii) of clause (35) of section 4"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(vi)"⟩, "sub-clauses (iv) to (viii) of clause (35) of section 4"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(vii)"⟩, "sub-clauses (iv) to (viii) of clause (35) of section 4"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(viii)"⟩, "sub-clauses (iv) to (viii) of clause (35) of section 4"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(vi)"⟩, "sub-clauses (vi) to (viii)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(vii)"⟩, "sub-clauses (vi) to (viii)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(2)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "174", "(viii)"⟩, "sub-clauses (vi) to (viii)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "175", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(ii)"⟩, "sub-clause (i), (ii) or (iii) of clause (35) of section 4"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "175", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "4", "(35)(iii)"⟩, "sub-clause (i), (ii) or (iii) of clause (35) of section 4"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "175", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "175", "(v)"⟩, "sub-clause (v)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "182", "(i)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "182", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "189", "(a)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "189", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "193", "(1)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "9", "(iii)"⟩, "clause (iii) of section 9"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "204", "(4)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "204", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"ajmer-tenancy-and-land-records-act-1950", "204", "(4)"⟩, ⟨"ajmer-tenancy-and-land-records-act-1950", "204", "(3)(ii)"⟩, "clause (ii) of sub-section (3)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AjmerTenancyAndLandRecordsAct1950
