import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CantonmentsExtensionOfRentControlLawsAct1957
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(3)", "(4)", "(4)(i)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(3)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(e)(i)", "(3)(e)(ii)", "(3)(f)", "(3)(f)(i)", "(3)(f)(ii)", "(3)(g)", "(3)(h)", "(3)(i)", "(3)(j)", "(3)(k)", "(3)(l)", "(3)(m)", "(2)", "(3)#2", "(3)(i)#2"])]


/-- Cantonments Extension of Rent Control Laws Act, 1957: every section's subdivision paths. Source: India Code the-cantonments-extension-of-rent-control-laws-act-1957. -/
def index : ActIndex := {
  id := "cantonments-extension-of-rent-control-laws-act-1957", title := "Cantonments Extension of Rent Control Laws Act, 1957",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4"] := by decide +kernel

end IndiaLaw.Corpus.A.CantonmentsExtensionOfRentControlLawsAct1957
