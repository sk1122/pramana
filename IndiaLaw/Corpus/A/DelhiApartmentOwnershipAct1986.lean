import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiApartmentOwnershipAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)"]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(f)(ii)", "(g)", "(h)", "(i)", "(j)", "(j)(i)", "(j)(ii)", "(j)(iii)", "(j)(iv)", "(j)(v)", "(j)(vi)", "(j)(vii)", "(k)", "(k)(i)", "(k)(ii)", "(l)", "(m)", "(m)(i)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)", "(u)", "(v)", "(w)", "(x)"]),
    ("4", ["(1)", "(2)", "(3)", "(5)", "(6)", "(7)", "(8)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(7)(i)", "(7)(i)(a)", "(8)", "(9)", "(10)", "(11)", "(12)"]),
    ("9", ["", "(a)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("13", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)", "(2)(a)", "(3)", "(4)", "(5)", "(6)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(3)(j)", "(3)(k)", "(3)(l)", "(3)(m)", "(3)(n)", "(3)(o)", "(3)(p)", "(3)(q)", "(3)(r)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)"]),
    ("16", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("17", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", ["", "(i)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)"])]


/-- Delhi Apartment Ownership Act, 1986: every section's subdivision paths. Source: India Code the-delhi-apartment-ownership-act-1986. -/
def index : ActIndex := {
  id := "delhi-apartment-ownership-act-1986", title := "Delhi Apartment Ownership Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4"] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiApartmentOwnershipAct1986
