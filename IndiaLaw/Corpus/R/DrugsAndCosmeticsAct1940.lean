import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DrugsAndCosmeticsAct1940

namespace IndiaLaw.Corpus.R.DrugsAndCosmeticsAct1940
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DrugsAndCosmeticsAct1940.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"drugs-and-cosmetics-act-1940", "22", "(2A)"⟩, ⟨"drugs-and-cosmetics-act-1940", "22", "(1)(cca)"⟩, "clause (cca)"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "36AC", "(3)"⟩, ⟨"drugs-and-cosmetics-act-1940", "30", "(1)(b)"⟩, "clause (b) of sub-section (1) of that section"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"drugs-and-cosmetics-act-1940", "3", "(g)(i)"⟩, ⟨"drugs-and-cosmetics-act-1940", "3", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "12", "(2)(c)"⟩, ⟨"drugs-and-cosmetics-act-1940", "9A", "(d)"⟩, "clause (d) of section 9A"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "22", "(2A)"⟩, ⟨"drugs-and-cosmetics-act-1940", "22", "(cc)"⟩, "clause (cc)"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "23", "(6)"⟩, ⟨"drugs-and-cosmetics-act-1940", "22", "(1)(cc)"⟩, "clause (cc) of sub-section (1) of section 22"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "33", "(2)(d)"⟩, ⟨"drugs-and-cosmetics-act-1940", "17A", "(d)"⟩, "clause (d) of section 17A"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "33", "(2)(dda)"⟩, ⟨"drugs-and-cosmetics-act-1940", "17E", "(d)"⟩, "clause (d) of section 17E"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "33J", "(a)"⟩, ⟨"drugs-and-cosmetics-act-1940", "33", "(1)(a)"⟩, "clause (a) of sub-section (1) of section 33"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "33J", "(b)"⟩, ⟨"drugs-and-cosmetics-act-1940", "33", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "33N", "(2)(g)"⟩, ⟨"drugs-and-cosmetics-act-1940", "33EE", "(d)"⟩, "clause (d) of section 33EE"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "33N", "(2)(gga)"⟩, ⟨"drugs-and-cosmetics-act-1940", "33EB", ""⟩, "section 33EB"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "36A", ""⟩, ⟨"drugs-and-cosmetics-act-1940", "33", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "36AB", "(1)"⟩, ⟨"drugs-and-cosmetics-act-1940", "13", "(a)"⟩, "clauses (a) and (b) of section 13"⟩,
  ⟨⟨"drugs-and-cosmetics-act-1940", "36AB", "(1)"⟩, ⟨"drugs-and-cosmetics-act-1940", "13", "(b)"⟩, "clauses (a) and (b) of section 13"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.DrugsAndCosmeticsAct1940
