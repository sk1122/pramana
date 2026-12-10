import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CodeOfCivilProcedure1908
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.LimitationAct1963
import IndiaLaw.Corpus.A.PresidencySmallCauseCourtsAct1882
import IndiaLaw.Corpus.A.SpecificReliefAct1963
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.CodeOfCivilProcedure1908
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CodeOfCivilProcedure1908.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.LimitationAct1963.index, IndiaLaw.Corpus.A.PresidencySmallCauseCourtsAct1882.index, IndiaLaw.Corpus.A.SpecificReliefAct1963.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"code-of-civil-procedure-1908", "8", ""⟩, ⟨"code-of-civil-procedure-1908", "75", "(a)"⟩, "clauses (a), (b) and (c), 76, 77, 157 and 158"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "42", "(4)(b)"⟩, ⟨"code-of-civil-procedure-1908", "42", "(2)(c)"⟩, "clause (b), or clause (c)"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "60", "(2)"⟩, ⟨"code-of-civil-procedure-1908", "60", "(1)(g)"⟩, "clause (g)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"code-of-civil-procedure-1908", "7", "(a)(i)"⟩, ⟨"code-of-civil-procedure-1908", "110", ""⟩, "sections 96 to 112 and 115"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "8", ""⟩, ⟨"code-of-civil-procedure-1908", "8", "(b)"⟩, "clauses (a), (b) and (c), 76, 77, 157 and 158"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "8", ""⟩, ⟨"code-of-civil-procedure-1908", "8", "(c)"⟩, "clauses (a), (b) and (c), 76, 77, 157 and 158"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "8", ""⟩, ⟨"code-of-civil-procedure-1908", "8", "(76)"⟩, "clauses (a), (b) and (c), 76, 77, 157 and 158"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "8", ""⟩, ⟨"code-of-civil-procedure-1908", "8", "(77)"⟩, "clauses (a), (b) and (c), 76, 77, 157 and 158"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "8", ""⟩, ⟨"code-of-civil-procedure-1908", "8", "(157)"⟩, "clauses (a), (b) and (c), 76, 77, 157 and 158"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "8", ""⟩, ⟨"code-of-civil-procedure-1908", "8", "(158)"⟩, "clauses (a), (b) and (c), 76, 77, 157 and 158"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "58", "(1)(i)"⟩, ⟨"code-of-civil-procedure-1908", "58", "(ii)"⟩, "clause (ii) or clause (iii)"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "58", "(1)(i)"⟩, ⟨"code-of-civil-procedure-1908", "58", "(iii)"⟩, "clause (ii) or clause (iii)"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "60", "(1)(o)"⟩, ⟨"code-of-civil-procedure-1908", "60", "(ia)"⟩, "clauses (g), (h), (i), (ia), (j), (l) and (o)"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "60", "(1)(o)"⟩, ⟨"code-of-civil-procedure-1908", "60", "(l)"⟩, "clauses (g), (h), (i), (ia), (j), (l) and (o)"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "60", "(1)(cc)"⟩, ⟨"code-of-civil-procedure-1908", "60", "(1)/proviso(g)"⟩, "clause (g) of the proviso to sub-section (1) of section 60"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "60", "(1)(cc)"⟩, ⟨"code-of-civil-procedure-1908", "60", "(1)/proviso(b)"⟩, "clause (b) of the proviso to sub-section (1) of section 60"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "104", "(1)(ff)"⟩, ⟨"code-of-civil-procedure-1908", "35A", ""⟩, "section 35A"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(7)"⟩, ⟨"code-of-civil-procedure-1908", "158", "(d)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(2)(c)"⟩, ⟨"code-of-civil-procedure-1908", "35A", ""⟩, "section 35A"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(2)(f)"⟩, ⟨"code-of-civil-procedure-1908", "35A", ""⟩, "section 35A"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(3)"⟩, ⟨"code-of-civil-procedure-1908", "158", "(47)"⟩, "clause 47"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(3)"⟩, ⟨"code-of-civil-procedure-1908", "158", "(97)"⟩, "clause 97"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(3)"⟩, ⟨"code-of-civil-procedure-1908", "158", "(103)"⟩, "clause 103"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(3)"⟩, ⟨"code-of-civil-procedure-1908", "158", "(104)"⟩, "clause 104"⟩,
  ⟨⟨"code-of-civil-procedure-1908", "158", "(3)"⟩, ⟨"code-of-civil-procedure-1908", "158", "(104)(h)"⟩, "sub-clause (h) of clause 104"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.CodeOfCivilProcedure1908
