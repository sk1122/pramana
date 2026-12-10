import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StreetVendorsProtectionOfLivelihoodAndRegulationOfStreetVendingAct2014
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)", "(4)"]),
    ("2", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1)(a)(iii)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(2)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(c)", "(2)(d)", "(3)"]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)"]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(3)"]),
    ("27", [""]),
    ("28", ["", "(a)", "(b)"]),
    ("29", ["(1)", "(2)"]),
    ("30", [""]),
    ("31", [""]),
    ("32", ["", "(a)", "(b)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["(1)", "(2)"]),
    ("36", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(3)", "(4)"]),
    ("37", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("38", ["(1)", "(2)"]),
    ("39", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)#2", "(2)(a)#2", "(2)(b)#2", "(2)(c)#2", "(2)(d)#2", "(2)(e)#2", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(a)#2", "(3)(b)#2", "(3)(c)#2", "(3)(d)#2", "(3)(e)#2", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(3)(j)", "(3)(k)", "(3)(l)", "(3)(m)", "(3)(n)", "(3)(o)", "(3)(p)", "(3)(q)", "(3)(r)", "(3)(s)", "(3)(t)", "(3)(u)", "(3)(v)", "(3)(w)", "(3)(x)", "(3)(y)", "(3)(z)", "(3)(za)", "(3)(zb)", "(3)(zb)(i)", "(3)(zb)(ii)", "(3)(zb)(iii)", "(3)(zb)(iv)", "(3)(zb)(v)", "(3)(zb)(vi)", "(3)(zb)(vii)", "(3)(zb)(viii)", "(3)(zc)", "(3)(a)#3", "(3)(b)#3", "(3)(c)#3", "(3)(d)#3", "(3)(e)#3", "(3)(f)#2", "(3)(g)#2", "(3)(h)#2", "(3)(i)#2", "(3)(j)#2"])]


/-- Street Vendors Protection of Livelihood and Regulation of Street Vending Act, 2014: every section's subdivision paths. Source: India Code the-street-vendors-protection-of-livelihood-and-regulation-of-street-vending-act-2014. -/
def index : ActIndex := {
  id := "street-vendors-protection-of-livelihood-and-regulation-of-street-vending-act-2014", title := "Street Vendors Protection of Livelihood and Regulation of Street Vending Act, 2014",
  sections := s1}

theorem section_count : index.sections.length = 39 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StreetVendorsProtectionOfLivelihoodAndRegulationOfStreetVendingAct2014
