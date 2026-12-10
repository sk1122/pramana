import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GovernorsEmolumentsAllowancesAndPrivilegesAct1982
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(aa)", "(b)", "(b)(i)", "(b)(ii)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["", "(a)", "(a)(i)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(a)"]),
    ("10", [""]),
    ("11", ["", "(i)", "(i)(a)", "(i)(b)", "(i)(c)", "(i)(d)", "(i)(e)", "(i)(f)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("12A", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""])]


/-- Governors Emoluments Allowances and Privileges Act, 1982: every section's subdivision paths. Source: India Code the-governors-emoluments-allowances-and-privileges-act-1982. -/
def index : ActIndex := {
  id := "governors-emoluments-allowances-and-privileges-act-1982", title := "Governors Emoluments Allowances and Privileges Act, 1982",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GovernorsEmolumentsAllowancesAndPrivilegesAct1982
