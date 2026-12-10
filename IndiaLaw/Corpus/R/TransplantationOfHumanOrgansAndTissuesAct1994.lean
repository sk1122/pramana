import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TransplantationOfHumanOrgansAndTissuesAct1994

namespace IndiaLaw.Corpus.R.TransplantationOfHumanOrgansAndTissuesAct1994
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TransplantationOfHumanOrgansAndTissuesAct1994.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "24", "(2)(ad)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "3", "(1A)"⟩, "sub-section (1A)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "2", "(c)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "9", "(4)(a)"⟩, "clause (a) or clause (b) of sub-section (4) of section 9"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "2", "(c)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "9", "(4)(b)"⟩, "clause (a) or clause (b) of sub-section (4) of section 9"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "17", "(i)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "9", "(4)(a)"⟩, "clause (a) of sub-section (4) of section 9"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "17", "(i)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "9", "(4)(b)"⟩, "clause (b) of sub-section (4) of section 9"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "19", "(e)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "19", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "19", "(b)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "19", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "19A", "(a)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "19A", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "19A", "(a)(i)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "19A", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "22", "(3)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "22", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "24", "(2)(aa)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "24", "(3)(i)"⟩, "clause (i) of sub-section 3"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "24", "(2)(eb)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "9", "(4)"⟩, "sub-section (4) of section 9"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "24", "(2)(i)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "13", "(3)(vi)"⟩, "clause (vi) of sub-section (3) of section 13"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "24", "(2)(ib)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "13B", "(d)"⟩, "clause (d) of section 13B"⟩,
  ⟨⟨"transplantation-of-human-organs-and-tissues-act-1994", "24", "(2)(o)"⟩, ⟨"transplantation-of-human-organs-and-tissues-act-1994", "22", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 22"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TransplantationOfHumanOrgansAndTissuesAct1994
