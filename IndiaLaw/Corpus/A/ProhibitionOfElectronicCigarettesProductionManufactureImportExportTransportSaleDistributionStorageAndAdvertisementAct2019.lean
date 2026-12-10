import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProhibitionOfElectronicCigarettesProductionManufactureImportExportTransportSaleDistributionStorageAndAdvertisementAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(b)(i)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(i)(i)", "(i)(ii)", "(i)(iii)", "(i)(iv)", "(i)(v)", "(i)(vi)", "(i)(vii)", "(j)", "(k)", "(l)"]),
    ("4", ["", "(i)"]),
    ("5", ["", "(a)"]),
    ("6", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)"])]


/-- Prohibition of Electronic Cigarettes Production Manufacture Import Export Transport Sale Distribution Storage and Advertisement Act, 2019: every section's subdivision paths. Source: India Code the-prohibition-of-electronic-cigarettes-production-manufacture-import-export-transport-sale-distribution-storage-and-advertisement-act-2019. -/
def index : ActIndex := {
  id := "prohibition-of-electronic-cigarettes-production-manufacture-import-export-transport-sale-distribution-storage-and-advertisement-act-2019", title := "Prohibition of Electronic Cigarettes Production Manufacture Import Export Transport Sale Distribution Storage and Advertisement Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProhibitionOfElectronicCigarettesProductionManufactureImportExportTransportSaleDistributionStorageAndAdvertisementAct2019
