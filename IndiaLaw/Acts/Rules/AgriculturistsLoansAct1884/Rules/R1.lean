import IndiaLaw.Acts.Rules.AgriculturistsLoansAct1884.RuleKinds

namespace IndiaLaw.Acts.Rules.AgriculturistsLoansAct1884
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Agriculturists' Loans Act, 1884; and Commencement. (2) It shall come into force on the first day of August, 1884."
def R1_s2 : T := txt!"(1) This section extends to the whole of India except the territories which, immediately before the 1st November, 1956, were comprised in Part B States. (2) The rest of this Act extends in the first instance only to Uttar Pradesh, the Central Provinces, Assam and Delhi and the territories which, immediately before the 1st November, 1956, were comprised in the States of Bombay, Punjab and Ajmer. (3) But any State Government may, from time to time, by notification in the Official Gazette, extend the rest of this Act to the whole or any part of the territories to which this Act extends under its administration."
def R1_s4 : T := txt!"(1) The State Government or, in a State for which there is a Board of Revenue of Financial Commissioner, such Board or Financial Commissioner, subject to the control of the State Government may, from time to time, *** make rules as to loans to be made to owners and occupiers of arable land, for the relief of distress, the purchase of seed or cattle, or any other purpose not specified in the Land Improvement Loans Act, 1883 (19 of 1883), but connected with agricultural objects. (2) All such rules shall be published in the Official Gazette."
def R1_s5 : T := txt!"C.P. and Berar by C.P. & Berar Acts 34 of 1947 and 54 of 1949; Coorg by Coorg Act 3 of 1936; Madras by Madras Act 16 of 1935; Orissa by Orissa Act 6 of 1937; and U.P. by U.P. Acts 12 of 1922, 12 of 1934 and 12 of 1948. Bombay by Bombay Act 27 of 1958. Repealed in its application to Malabar District of Kerala by Kerala Act 27 of 1961. Extended to the whole of Madhya Pradesh by M.P. Act 27 of 1958 (when notified). Extended to the Hyderabad and Saurashtra area of the State of Bombay by Bombay Act 27 of 1958. Extended to Goa, Daman and Diu with modifications, by Reg. 12 of 1962, s. 3 and Schedule. This Act as at present in force in the State of Gujarat extended to the Union territory of Dadra and Nagar Haveli by G. S. R. 1638, date 3-12-1962. Extended to the Whole of the Union territory of Lakshadweep : vide Reg. 8 of 1965, s. 3 and Schedule. (w.e.f. 1-10-1967). (3) Every rule made by the State Government or a Board of Revenue or a Financial Commissioner under this Act shall be laid, as soon as may be after it is made, before the State Legislature.\"."
def R1_s6 : T := txt!"Every loan made in accordance with such rules, all interest (if any) chargeable thereon, and costs (if any) incurred in making or recovering the same, shall, when they become due, be recoverable from the person to whom the loan was made, or from any person who has become surety for the repayment thereof, as if they were arrears of land-revenue or costs incurred in recovering the same due by the person to whom the loan was made or by his surety."
def R1_s7 : T := txt!"When a loan is made under this Act to the members of a village community or to any other persons on such terms that all of them are jointly and severally bound to the Government for the payment of the whole amount payable in respect thereof, and a statement showing the portion of that amount which as among themselves each is bound to contribute is entered upon the order granting the loan and is signed, marked, or sealed by each of them or his agent duly authorized in this behalf and by the officer making the order, that statement shall be conclusive evidence of the portion of that amount which as among themselves each of those persons is bound to contribute."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s1, 89, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 406, txt!"any State Government may", txt!"may", .power, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s4, 169, txt!"the State Government may", txt!"may", .power, .governmentOfTheState, .nobody, 1⟩,
  ⟨R1_s4, 501, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 894, txt!"the State Government or a Board of Revenue or a Financial Commissioner under this Act shall", txt!"shall", .duty, .governmentOfTheState, .state, 1⟩,
  ⟨R1_s6, 151, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s7, 536, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.AgriculturistsLoansAct1884
