import IndiaLaw.Acts.Rules.MussalmanWakfRepealAct2025.RuleKinds

namespace IndiaLaw.Acts.Rules.MussalmanWakfRepealAct2025
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Mussalman Wakf (Repeal) Act, 2025. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"(1) The Mussalman Wakf Act, 1923 is hereby repealed. (2) The repeal by this Act shall not affect the previous operation of the Act so repealed or anything duly done or suffered thereunder, or any obligation or liability accrued or incurred under the Act so repealed, or any legal proceeding or remedy in respect of any such obligation or liability, as aforesaid, and any such legal proceeding or remedy may be continued or enforced as if this Act had not been passed. STATEMENT OF OBJECTS AND REASONS The Mussalman Wakf Act, 1923, a colonial-era legislation, has become outdated and inadequate for effective management of waqf property in modern India. It is proposed to repeal the said Act to ensure uniformity, transparency, and accountability in administration and management of waqf properties through the Waqf Act, 1995. This repeal will eliminate inconsistencies and ambiguities resulting from the continued existence of this redundant Act. 2. The Bill seeks to achieve the above objectives. KIREN RIJIJU. N EW D ELHI; The 6th August, 2024."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 73, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 80, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 403, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.MussalmanWakfRepealAct2025
