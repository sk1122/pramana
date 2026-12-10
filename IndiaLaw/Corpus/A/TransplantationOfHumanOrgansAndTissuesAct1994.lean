import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TransplantationOfHumanOrgansAndTissuesAct1994
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(ha)", "(ha)(i)", "(hb)", "(hb)(i)", "(j)", "(k)", "(k)(i)", "(l)", "(m)", "(n)", "(o)", "(oa)", "(ob)", "(p)", "(q)"]),
    ("3", ["(1)", "(1A)", "(1A)(i)", "(1A)(ii)", "(1A)(iii)", "(1B)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(i)", "(6)(ii)", "(6)(iii)", "(6)(iv)", "(7)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["", "(a)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(1A)", "(1B)", "(1C)", "(1C)(i)", "(1C)(ii)", "(1C)(iii)", "(2)", "(3)", "(3A)", "(3A)(a)", "(5)", "(6)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)", "(3)(iva)", "(3)(iva)(v)"]),
    ("13A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"]),
    ("13B", ["", "(a)", "(b)", "(c)"]),
    ("13C", [""]),
    ("13D", [""]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("14A", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["", "(i)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["", "(a)", "(b)", "(c)", "(e)", "(a)#2", "(b)#2", "(g)"]),
    ("19A", ["", "(a)", "(a)(i)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)"]),
    ("22", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(ab)", "(2)(ac)", "(2)(ad)", "(2)(ae)", "(2)(b)", "(2)(ba)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(ea)", "(2)(eb)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(ia)", "(2)(ib)", "(2)(ic)", "(2)(id)", "(2)(j)", "(2)(k)", "(2)(ka)", "(2)(kb)", "(2)(kc)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(3)"]),
    ("25", ["(1)", "(2)"])]


/-- Transplantation of Human Organs and Tissues Act, 1994: every section's subdivision paths. Source: India Code the-transplantation-of-human-organs-and-tissues-act-1994. -/
def index : ActIndex := {
  id := "transplantation-of-human-organs-and-tissues-act-1994", title := "Transplantation of Human Organs and Tissues Act, 1994",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["9"] := by decide +kernel

end IndiaLaw.Corpus.A.TransplantationOfHumanOrgansAndTissuesAct1994
