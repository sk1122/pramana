import IndiaLaw.Stale.Concordance

/-! Citations of the repealed codes in central Acts, part 2: census-act-1948 s.12 to companies-profits-surtax-act-1964 s.23.
Source: the official India Code text of each Act (build/corpus-official). -/

namespace IndiaLaw.Stale.Cites2
open IndiaLaw IndiaLaw.Stale

def cites : List OldCite := [
  ⟨"census-act-1948", "12", { code := "crpc", sec := "197", path := "" }⟩,
  ⟨"central-excise-act-1944", "14", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"central-excise-act-1944", "14", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"central-excise-act-1944", "23G", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"central-excise-act-1944", "32P", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"central-excise-act-1944", "32P", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"central-excise-act-1944", "32P", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "70", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "70", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "105", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "111", { code := "iea", sec := "123", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "111", { code := "iea", sec := "124", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "111", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "111", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "111", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "111", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"central-goods-and-services-tax-act-2017", "156", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"central-provinces-court-of-wards-act-1899", "19", { code := "ipc", sec := "161", path := "" }⟩,
  ⟨"central-provinces-court-of-wards-act-1899", "19", { code := "ipc", sec := "162", path := "" }⟩,
  ⟨"central-provinces-court-of-wards-act-1899", "19", { code := "ipc", sec := "163", path := "" }⟩,
  ⟨"central-provinces-court-of-wards-act-1899", "19", { code := "ipc", sec := "164", path := "" }⟩,
  ⟨"central-provinces-court-of-wards-act-1899", "19", { code := "ipc", sec := "165", path := "" }⟩,
  ⟨"central-provinces-land-revenue-act-1881", "134", { code := "ipc", sec := "434", path := "" }⟩,
  ⟨"central-sales-tax-act-1956", "22", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"central-sales-tax-act-1956", "22", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"central-sales-tax-act-1956", "22", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"central-vigilance-commission-act-2003", "8B", { code := "crpc", sec := "173", path := "" }⟩,
  ⟨"central-vigilance-commission-act-2003", "12", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"central-vigilance-commission-act-2003", "12", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"central-vigilance-commission-act-2003", "12", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"central-vigilance-commission-act-2003", "12", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"central-vigilance-commission-act-2003", "16", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"chartered-accountants-act-1949", "30E", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"chemical-weapons-convention-act-2000", "54", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"chit-funds-act-1982", "83", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"cigarettes-and-other-tobacco-products-prohibition-of-advertisement-and-regulation-of-trade-and-commerce-production-supply-and-distribution-act-2003", "25", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"cinematograph-act-1952", "7", { code := "crpc", sec := "29", path := "" }⟩,
  ⟨"cinematograph-act-1952", "7E", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"civil-defence-act-1968", "19", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"civil-liability-for-nuclear-damage-act-2010", "12", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"civil-liability-for-nuclear-damage-act-2010", "34", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"civil-liability-for-nuclear-damage-act-2010", "34", { code := "ipc", sec := "219", path := "" }⟩,
  ⟨"civil-liability-for-nuclear-damage-act-2010", "34", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"civil-liability-for-nuclear-damage-act-2010", "34", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"clinical-establishments-registration-and-regulation-act-2010", "50", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "7B", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "10", { code := "ipc", sec := "175", path := "" }⟩,
  ⟨"coal-mines-provident-fund-and-miscellaneous-provisions-act-1948", "10", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"coast-guard-act-1978", "80", { code := "iea", sec := "123", path := "" }⟩,
  ⟨"coast-guard-act-1978", "80", { code := "iea", sec := "124", path := "" }⟩,
  ⟨"coast-guard-act-1978", "81", { code := "crpc", sec := "285", path := "" }⟩,
  ⟨"coast-guard-act-1978", "95", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"coast-guard-act-1978", "95", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"coast-guard-act-1978", "95", { code := "crpc", sec := "345", path := "" }⟩,
  ⟨"coast-guard-act-1978", "95", { code := "crpc", sec := "346", path := "" }⟩,
  ⟨"coastal-aquaculture-authority-act-2005", "13A", { code := "crpc", sec := "345", path := "" }⟩,
  ⟨"coastal-aquaculture-authority-act-2005", "13A", { code := "crpc", sec := "346", path := "" }⟩,
  ⟨"code-on-social-security-2020", "50", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"code-on-social-security-2020", "56", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"code-on-social-security-2020", "95", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"code-on-social-security-2020", "122", { code := "ipc", sec := "175", path := "" }⟩,
  ⟨"code-on-social-security-2020", "122", { code := "ipc", sec := "176", path := "" }⟩,
  ⟨"code-on-social-security-2020", "125", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"code-on-social-security-2020", "146", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"code-on-wages-2019", "45", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"code-on-wages-2019", "51", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"code-on-wages-2019", "51", { code := "ipc", sec := "175", path := "" }⟩,
  ⟨"code-on-wages-2019", "51", { code := "ipc", sec := "176", path := "" }⟩,
  ⟨"coinage-act-2011", "21", { code := "crpc", sec := "260", path := "" }⟩,
  ⟨"collection-of-statistics-act-2008", "29", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "24", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"commission-of-sati-prevention-act-1987", "22", { code := "ipc", sec := "309", path := "" }⟩,
  ⟨"commissions-for-protection-of-child-rights-act-2005", "14", { code := "crpc", sec := "346", path := "" }⟩,
  ⟨"commissions-for-protection-of-child-rights-act-2005", "32", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "176", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "177", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "175", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "178", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "179", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "180", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "5", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"commissions-of-inquiry-act-1952", "10", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"companies-act-2013", "212", { code := "crpc", sec := "173", path := "" }⟩,
  ⟨"companies-act-2013", "223", { code := "iea", sec := "76", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "ipc", sec := "182", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "iea", sec := "123", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "iea", sec := "124", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "ipc", sec := "193", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "ipc", sec := "228", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "ipc", sec := "196", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "crpc", sec := "195", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "crpc", sec := "167", path := "(2A)" }⟩,
  ⟨"companies-act-2013", "252", { code := "crpc", sec := "167", path := "" }⟩,
  ⟨"companies-act-2013", "252", { code := "crpc", sec := "250", path := "" }⟩,
  ⟨"companies-profits-surtax-act-1964", "23", { code := "ipc", sec := "20", path := "" }⟩,
  ⟨"companies-profits-surtax-act-1964", "23", { code := "ipc", sec := "21", path := "" }⟩,
  ⟨"companies-profits-surtax-act-1964", "23", { code := "ipc", sec := "22", path := "" }⟩]

/-- Citations whose cited section has no successor read yet (no row in the concordance, no clear text match):
not counted as live or dead. -/
def unread : List OldCite := [
]

/-- Each cited section existed in its code. -/
theorem known : cites.all (fun c => oldIndex.has c.old) = true := by decide +kernel

/-- Each citation is live (its successor exists in the new code) or dead (no successor). -/
theorem classified : cites.all (fun c => c.live IndiaLaw.index concordance || c.dead concordance) = true := by
  decide +kernel

/-- The dead citations in this part: (Act, section, code, cited section). -/
theorem dead : (cites.filter (OldCite.dead concordance)).map (fun c => (c.src, c.srcSec, c.old.code, c.old.sec)) =
    [("central-provinces-court-of-wards-act-1899", "19", "ipc", "161"), ("central-provinces-court-of-wards-act-1899", "19", "ipc", "162"), ("central-provinces-court-of-wards-act-1899", "19", "ipc", "163"), ("central-provinces-court-of-wards-act-1899", "19", "ipc", "164"), ("central-provinces-court-of-wards-act-1899", "19", "ipc", "165"), ("commission-of-sati-prevention-act-1987", "22", "ipc", "309")] := by decide +kernel

theorem live_count : (cites.filter (OldCite.live IndiaLaw.index concordance)).length = 94 := by
  decide +kernel

/-- The unread citations are indeed neither live nor dead under the concordance. -/
theorem unread_open : unread.all (fun c => !(c.live IndiaLaw.index concordance || c.dead concordance)) = true := by
  decide +kernel

end IndiaLaw.Stale.Cites2
