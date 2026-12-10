import IndiaLaw.Acts.Rules.DissolutionOfMuslimMarriagesAct1939.RuleKinds

namespace IndiaLaw.Acts.Rules.DissolutionOfMuslimMarriagesAct1939
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the Dissolution of Muslim Marriages Act, 1939. 1 2 3 (2) It extends to the whole of India *** ."
def R1_s2 : T := txt!"A woman married under Muslim law shall be entitle to obtain a decree for the dissolution of her marriage on any one or more of the following grounds, namely: –– (i) that the whereabouts of the husband have not been known for a period of four years; (ii) that the husband has neglected or has failed to provide for her maintenance for a period of two years; (iii) that the husband has been sentenced to imprisonment for a period of seven years or upwards; (iv) that the husband has failed to perform, without reasonable cause, his marital obligations for a period of three years; (v) that the husband was impotent at the time of the marriage and continues to be so; (vi) that the husband has been insane for a period of two years or is suffering from *** a virulent venereal disease; (vii) that she, having been given in marriage by her father or other guardian before she attained the age of fifteen years, repudiated the marriage before attaining the age of eighteen years : Provided that the marriage has not been consummated ; (w.e.f. 31-10- 2019). 3. its application to Pondicherry, in section 1, after sub-section (2), the following shall be inserted— ―Provided that nothing contained in this Act shall apply to the Renoncants of the Union territory of Pondicherry.‖ — (Vide Act 26 of 1968). The Act has been extended to Dadra and Nagar Haveli by Reg. 6 of 1963, s. 2 and Sch. I. (viii) that the husband treats her with cruelty, that is to say, — (a) habitually assaults her or makes her life miserable by cruelty of conduct even if such conduct does not amount to physical ill-treatment, or (b) associates with women of evil repute or leads an infamous life, or (c) attempts to force her to lead an immoral life, or (d) disposes of her property of prevents her exercising her legal rights over it, or (e) obstructs her in the observance of her religious profession or practice, or (f) if he has more wives than one, does not treat her equitably in accordance with the injunctions of the Qoran; (ix) on any other ground which is recognised as valid for the dissolution of marriages under muslim law : Provided that — (a) no decree shall be passed on ground (iii) until the sentence has become final; (b) a decree passed on ground (i) shall not take effect for a period of six months from the date of such decree, and if the husband appears either in person or through an authorised agent within that period and satisfies the Court that he is prepared to perform his conjugal duties, the Court shall set aside the said decree; and (c) before passing a decree on ground (v) the Court shall, on application by the husband, make an order requiring the husband to satisfy the Court within a period of one year from the date of such order that he has ceased to be impotent, and if the husband so satisfies the Court within such period, no decree shall be passed on the said ground."
def R1_s3 : T := txt!"In a suit to which clause (i) of section 2 applies — (a) the names and addresses of the persons who would have been the heirs of the husband under Muslim law if he had died on the date of the filing of the plant shall be stated in the plaint, (b) notice of the suit shall be served on such persons, and (c) such persons shall have the right to be heard in the suit : Provided that paternal uncle and brother of the husband, if any, shall be cited as party even if he or they are not heirs."
def R1_s4 : T := txt!"The renunciation of Islam by a married Muslim woman or her conversion to a faith other than Islam shall not by itself operate to dissolve her marriage : Provided that after such renunciation, or conversion, the woman shall be entitled to obtain a decree for the dissolution of her marriage on any of the grounds mentioned in section 2: Provided further that the provisions of this section shall not apply to a woman converted to Islam from some other faith who re-embraces her former faith."
def R1_s5 : T := txt!"Nothing contained in this Act shall affect any right which a married woman may have under Muslim law to her dower or any part thereof on the dissolution of her marriage. 6. Repeal of section 5 of Act 26 of 1937. Rep. by the Repealing and Amending Act, 1942 (25 of 1942), s. 2 and the First Schedule ."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 33, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 1142, txt!"shall", txt!"shall", .duty, .nobody, .unionTerritory, 1⟩,
  ⟨R1_s2, 1210, txt!"shall", txt!"shall", .duty, .nobody, .unionTerritory, 1⟩,
  ⟨R1_s2, 2152, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 2255, txt!"shall not", txt!"shall not", .prohibition, .nobody, .person, 1⟩,
  ⟨R1_s2, 2504, txt!"the Court shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s2, 2593, txt!"the Court shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s2, 2821, txt!"the Court within such period, no decree shall", txt!"shall", .duty, .court, .nobody, 1⟩,
  ⟨R1_s3, 86, txt!"the persons who would have been the heirs of the husband under Muslim law if he had died on the date of the filing of the plant shall", txt!"shall", .duty, .person, .nobody, 1⟩,
  ⟨R1_s3, 268, txt!"shall", txt!"shall", .duty, .nobody, .person, 1⟩,
  ⟨R1_s3, 314, txt!"persons shall have the right", txt!"shall have the right", .right, .person, .nobody, 1⟩,
  ⟨R1_s3, 434, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 98, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 217, txt!"shall be entitled", txt!"shall be entitled", .right, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 389, txt!"shall not", txt!"shall not", .prohibition, .nobody, .nobody, 1⟩,
  ⟨R1_s5, 30, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.DissolutionOfMuslimMarriagesAct1939
