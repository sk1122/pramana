import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmyAct1950
import IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003
import IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946
import IndiaLaw.Corpus.A.LokpalAndLokayuktasAct2013
import IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988

namespace IndiaLaw.Corpus.R.LokpalAndLokayuktasAct2013
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmyAct1950.index, IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003.index, IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946.index, IndiaLaw.Corpus.A.LokpalAndLokayuktasAct2013.index, IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "13", "(3)"⟩, ⟨"prevention-of-corruption-act-1988", "1", ""⟩, "section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(a)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(b)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(c)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(d)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(e)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(f)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(g)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "2", "(1)(o)"⟩, ⟨"army-act-1950", "14", "(1)(h)"⟩, "clauses (a) to (h) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "20", "(1)(a)"⟩, ⟨"lokpal-and-lokayuktas-act-2013", "20", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "24", ""⟩, ⟨"lokpal-and-lokayuktas-act-2013", "14", ""⟩, "clause (a) or clause (b) or clause (c) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "32", "(1)(i)"⟩, ⟨"lokpal-and-lokayuktas-act-2013", "32", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "32", "(1)(i)"⟩, ⟨"lokpal-and-lokayuktas-act-2013", "14", ""⟩, "clause(e) or clause (f) of sub-section (1) of section 14"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "59", "(2)(d)"⟩, ⟨"lokpal-and-lokayuktas-act-2013", "27", "(1)(vi)"⟩, "clause (vi) of sub-section (1) of section 27"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "59", "(2)(j)"⟩, ⟨"lokpal-and-lokayuktas-act-2013", "44", "(5)"⟩, "sub-section (5) of section 44"⟩,
  ⟨⟨"lokpal-and-lokayuktas-act-2013", "63", "(1)"⟩, ⟨"lokpal-and-lokayuktas-act-2013", "8A", ""⟩, "clause (a) of sub-section (1) of section 8A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.LokpalAndLokayuktasAct2013
