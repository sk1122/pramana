import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CinematographAct1952
import IndiaLaw.Corpus.A.CopyrightAct1957
import IndiaLaw.Corpus.A.SpecificReliefAct1963
import IndiaLaw.Corpus.A.StatesReorganisationAct1956
import IndiaLaw.Corpus.A.TradeMarksAct1999

namespace IndiaLaw.Corpus.R.CopyrightAct1957
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CinematographAct1952.index, IndiaLaw.Corpus.A.CopyrightAct1957.index, IndiaLaw.Corpus.A.SpecificReliefAct1963.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index, IndiaLaw.Corpus.A.TradeMarksAct1999.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"copyright-act-1957", "32", "(4)(cc)"⟩, ⟨"copyright-act-1957", "32", "(6)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"copyright-act-1957", "32", "(4)(cc)"⟩, ⟨"copyright-act-1957", "32", "(6)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"copyright-act-1957", "32", "(6)"⟩, ⟨"copyright-act-1957", "32A", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"copyright-act-1957", "12", "(1)"⟩, ⟨"states-reorganisation-act-1956", "15", ""⟩, "section 15 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"copyright-act-1957", "32", "(4)(i)"⟩, ⟨"copyright-act-1957", "32", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"copyright-act-1957", "37", "(3)(a)"⟩, ⟨"copyright-act-1957", "37", "(c)"⟩, "clause (c) or clause (d)"⟩,
  ⟨⟨"copyright-act-1957", "37", "(3)(a)"⟩, ⟨"copyright-act-1957", "37", "(d)"⟩, "clause (c) or clause (d)"⟩,
  ⟨⟨"copyright-act-1957", "51", "(a)(i)"⟩, ⟨"copyright-act-1957", "51", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"copyright-act-1957", "52", "(1)(t)"⟩, ⟨"copyright-act-1957", "2", "(c)(iii)"⟩, "sub-clause (iii) of clause (c) of section 2"⟩,
  ⟨⟨"copyright-act-1957", "52", "(1)(y)"⟩, ⟨"copyright-act-1957", "52", "(b)(i)"⟩, "sub-clause (i) of clause (b)"⟩,
  ⟨⟨"copyright-act-1957", "57", "(1)(a)"⟩, ⟨"copyright-act-1957", "52", "(1)(aa)"⟩, "clause (aa) of sub-section (1) of section 52"⟩,
  ⟨⟨"copyright-act-1957", "78", "(2)(c)"⟩, ⟨"copyright-act-1957", "78", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"copyright-act-1957", "78", "(2)(cd)"⟩, ⟨"copyright-act-1957", "34", "(1)(d)"⟩, "clause (d) of that sub-section"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.CopyrightAct1957
