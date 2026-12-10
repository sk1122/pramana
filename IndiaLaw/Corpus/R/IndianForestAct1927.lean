import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianForestAct1927

namespace IndiaLaw.Corpus.R.IndianForestAct1927
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianForestAct1927.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-forest-act-1927", "26", "(5)(ii)"⟩, ⟨"indian-forest-act-1927", "26", "(1)(f)"⟩, "clause (f)"⟩,
  ⟨⟨"indian-forest-act-1927", "26", "(5)(i)(iii)"⟩, ⟨"indian-forest-act-1927", "26", "(1)(f)"⟩, "clause (f)"⟩,
  ⟨⟨"indian-forest-act-1927", "26", "(5)(i)(iv)"⟩, ⟨"indian-forest-act-1927", "26", "(1)(f)"⟩, "clause (b) or clause (f) or clause (g) or clause (h)"⟩,
  ⟨⟨"indian-forest-act-1927", "26", "(5)(i)(iv)"⟩, ⟨"indian-forest-act-1927", "26", "(1)(g)"⟩, "clause (b) or clause (f) or clause (g) or clause (h)"⟩,
  ⟨⟨"indian-forest-act-1927", "33", "(2)(i)"⟩, ⟨"indian-forest-act-1927", "33", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"indian-forest-act-1927", "35", "(2)"⟩, ⟨"indian-forest-act-1927", "35", "(1)(b)(i)"⟩, "clause (i) of sub-section (1)"⟩,
  ⟨⟨"indian-forest-act-1927", "52D", "(5)"⟩, ⟨"indian-forest-act-1927", "52D", "(1)"⟩, "sub-sections (l), (2) or (4)"⟩,
  ⟨⟨"indian-forest-act-1927", "61", "(b)"⟩, ⟨"indian-forest-act-1927", "52", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"indian-forest-act-1927", "69", "(1)"⟩, ⟨"indian-forest-act-1927", "63", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"indian-forest-act-1927", "69", "(1)"⟩, ⟨"indian-forest-act-1927", "82", "(1)(c)"⟩, "clauses (c) and (I)"⟩,
  ⟨⟨"indian-forest-act-1927", "73", "(3)"⟩, ⟨"indian-forest-act-1927", "73", "(1)(c)"⟩, "clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-forest-act-1927", "5", "(4)(a)(iii)"⟩, ⟨"indian-forest-act-1927", "5", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"indian-forest-act-1927", "5", "(4)(a)(iii)"⟩, ⟨"indian-forest-act-1927", "5", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"indian-forest-act-1927", "5", "(4)(a)(v)"⟩, ⟨"indian-forest-act-1927", "5", "(7)"⟩, "clause (7)"⟩,
  ⟨⟨"indian-forest-act-1927", "6", ""⟩, ⟨"indian-forest-act-1927", "3", ""⟩, "section 3 of the Indian Forest Act, 1927"⟩,
  ⟨⟨"indian-forest-act-1927", "7", "(2)"⟩, ⟨"indian-forest-act-1927", "7", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"indian-forest-act-1927", "9", ""⟩, ⟨"indian-forest-act-1927", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indian-forest-act-1927", "9", "(b)"⟩, ⟨"indian-forest-act-1927", "4", ""⟩, "section 4 or section 5"⟩,
  ⟨⟨"indian-forest-act-1927", "24", "(1)"⟩, ⟨"indian-forest-act-1927", "15", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 15"⟩,
  ⟨⟨"indian-forest-act-1927", "26", "(2)(a)"⟩, ⟨"indian-forest-act-1927", "15", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 15"⟩,
  ⟨⟨"indian-forest-act-1927", "26", "(5)(i)"⟩, ⟨"indian-forest-act-1927", "26", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"indian-forest-act-1927", "33", "(2)(ii)"⟩, ⟨"indian-forest-act-1927", "33", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"indian-forest-act-1927", "38", "(3)(e)"⟩, ⟨"indian-forest-act-1927", "38", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"indian-forest-act-1927", "38", "(3)(e)(ii)"⟩, ⟨"indian-forest-act-1927", "38", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"indian-forest-act-1927", "41", "(3)(b)"⟩, ⟨"indian-forest-act-1927", "41", "(hh)"⟩, "clause (hh)"⟩,
  ⟨⟨"indian-forest-act-1927", "52", "(2)(a)"⟩, ⟨"indian-forest-act-1927", "52", "(1A)"⟩, "sub-section (1A)"⟩,
  ⟨⟨"indian-forest-act-1927", "61", ""⟩, ⟨"indian-forest-act-1927", "61A", ""⟩, "section 61A"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(3)"⟩, ⟨"indian-forest-act-1927", "61C", ""⟩, "section 61C or 61D"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(3)"⟩, ⟨"indian-forest-act-1927", "61D", ""⟩, "section 61C or 61D"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(3)"⟩, ⟨"indian-forest-act-1927", "61A", ""⟩, "section 61A"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(1)"⟩, ⟨"indian-forest-act-1927", "61A", ""⟩, "section 61A"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(2)"⟩, ⟨"indian-forest-act-1927", "61A", ""⟩, "section 61A"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(2)"⟩, ⟨"indian-forest-act-1927", "61D", ""⟩, "section 61D"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(1)"⟩, ⟨"indian-forest-act-1927", "61C", ""⟩, "section 61A or section 61C"⟩,
  ⟨⟨"indian-forest-act-1927", "61F", "(2)"⟩, ⟨"indian-forest-act-1927", "61C", ""⟩, "section 61A or section 61C or section 61D"⟩,
  ⟨⟨"indian-forest-act-1927", "61G", ""⟩, ⟨"indian-forest-act-1927", "61A", ""⟩, "section 61A"⟩,
  ⟨⟨"indian-forest-act-1927", "61G", ""⟩, ⟨"indian-forest-act-1927", "61C", ""⟩, "section 61C"⟩,
  ⟨⟨"indian-forest-act-1927", "61G", ""⟩, ⟨"indian-forest-act-1927", "61D", ""⟩, "section 61D"⟩,
  ⟨⟨"indian-forest-act-1927", "64", "(3)"⟩, ⟨"indian-forest-act-1927", "30", "(c)"⟩, "clause (c) of section 30"⟩,
  ⟨⟨"indian-forest-act-1927", "69", "(1)"⟩, ⟨"indian-forest-act-1927", "69", "(I)"⟩, "clauses (c) and (I)"⟩,
  ⟨⟨"indian-forest-act-1927", "69", "(1)"⟩, ⟨"indian-forest-act-1927", "69", "(c)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"indian-forest-act-1927", "69", "(1)"⟩, ⟨"indian-forest-act-1927", "69", "(d)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"indian-forest-act-1927", "72", "(2)"⟩, ⟨"indian-forest-act-1927", "72", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"indian-forest-act-1927", "73", "(1)(c)"⟩, ⟨"indian-forest-act-1927", "73", "(b)"⟩, "clause (b) and (c)"⟩,
  ⟨⟨"indian-forest-act-1927", "73", "(1)(c)"⟩, ⟨"indian-forest-act-1927", "73", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"indian-forest-act-1927", "78", "(c)"⟩, ⟨"indian-forest-act-1927", "76A", ""⟩, "Section 76A"⟩,
  ⟨⟨"indian-forest-act-1927", "79", "(2)(c)"⟩, ⟨"indian-forest-act-1927", "79A", ""⟩, "Section 79A to 79C"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 17 := by decide +kernel

end IndiaLaw.Corpus.R.IndianForestAct1927
