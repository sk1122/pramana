import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.CompetitionAct2002
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.CompetitionAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.CompetitionAct2002.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"competition-act-2002", "35", "(2)"⟩, ⟨"company-secretaries-act-1980", "6", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"competition-act-2002", "2", "(ba)"⟩, ⟨"competition-act-2002", "53A", ""⟩, "sub-section (1) of section 53A"⟩,
  ⟨⟨"competition-act-2002", "4", "(2)(a)(i)"⟩, ⟨"competition-act-2002", "4", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"competition-act-2002", "4", "(2)(c)"⟩, ⟨"competition-act-2002", "5", "/expl1"⟩, "clause (b) of the Explanation to section 5"⟩,
  ⟨⟨"competition-act-2002", "6", "(4)"⟩, ⟨"competition-act-2002", "6", "(2A)"⟩, "sub-sections (2A) and (3)"⟩,
  ⟨⟨"competition-act-2002", "6", "(5)"⟩, ⟨"competition-act-2002", "6", "(2A)"⟩, "sub-section (2) or sub-section (2A)"⟩,
  ⟨⟨"competition-act-2002", "6", "(7)"⟩, ⟨"competition-act-2002", "6", "(2A)"⟩, "sub-sections (2), (2A) and (4)"⟩,
  ⟨⟨"competition-act-2002", "6A", ""⟩, ⟨"competition-act-2002", "6", "(2A)"⟩, "sub-section (2A) of section 6"⟩,
  ⟨⟨"competition-act-2002", "11", "(3)"⟩, ⟨"competition-act-2002", "11", "(2)(d)"⟩, "clause (d) or clause (e) of that sub-section"⟩,
  ⟨⟨"competition-act-2002", "11", "(3)"⟩, ⟨"competition-act-2002", "11", "(2)(e)"⟩, "clause (d) or clause (e) of that sub-section"⟩,
  ⟨⟨"competition-act-2002", "27", "(g)"⟩, ⟨"competition-act-2002", "5", "/expl1"⟩, "clause (b) of the Explanation to section 5"⟩,
  ⟨⟨"competition-act-2002", "29", "(2)"⟩, ⟨"competition-act-2002", "1A", ""⟩, "section (1A)"⟩,
  ⟨⟨"competition-act-2002", "43A", ""⟩, ⟨"competition-act-2002", "6", "(2A)"⟩, "sub-section (2A) of section 6"⟩,
  ⟨⟨"competition-act-2002", "53", "(3)"⟩, ⟨"companies-act-2013", "410", ""⟩, "section 410 of the Companies Act, 2013"⟩,
  ⟨⟨"competition-act-2002", "53B", "(1)"⟩, ⟨"competition-act-2002", "53A", ""⟩, "clause (a) of section 53A"⟩,
  ⟨⟨"competition-act-2002", "53R", "(3)"⟩, ⟨"competition-act-2002", "35", "/expl1"⟩, "the Explanation to section 35"⟩,
  ⟨⟨"competition-act-2002", "63", "(2)(ab)"⟩, ⟨"competition-act-2002", "5", "/expl1"⟩, "clause (b) of the Explanation to section 5"⟩,
  ⟨⟨"competition-act-2002", "63", "(2)(ab)"⟩, ⟨"competition-act-2002", "63", "(b)(i)"⟩, "sub-clause (i) of clause (b)"⟩,
  ⟨⟨"competition-act-2002", "63", "(2)(da)"⟩, ⟨"competition-act-2002", "1A", ""⟩, "section (1A) of section 16"⟩,
  ⟨⟨"competition-act-2002", "64", "(2)(a)"⟩, ⟨"competition-act-2002", "4", "/expl1"⟩, "clause (b) of the Explanation to section 4"⟩,
  ⟨⟨"competition-act-2002", "64", "(2)(cc)"⟩, ⟨"competition-act-2002", "6A", "(b)"⟩, "clause (b) of section 6A"⟩,
  ⟨⟨"competition-act-2002", "64", "(2)(gc)"⟩, ⟨"competition-act-2002", "46", "(4)"⟩, "sub-section (4) of section 46"⟩,
  ⟨⟨"competition-act-2002", "64", "(2)(gd)"⟩, ⟨"competition-act-2002", "48", "/expl1"⟩, "clause (c) of Explanation to section 48"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 5 := by decide +kernel

end IndiaLaw.Corpus.R.CompetitionAct2002
