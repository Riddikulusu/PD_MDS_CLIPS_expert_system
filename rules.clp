;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; PARKINSONISM INPUT & DISEASE HISTORY TEMPLATES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate motor_symptoms
    (slot bradykinesia (type SYMBOL)
        (allowed-symbols Y N))
    (slot rigidity (type SYMBOL)
        (allowed-symbols Y N))
    (slot rest_tremor (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate disease_history
    (slot onset_years (type INTEGER)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; SUPPORTIVE CRITERIA TEMPLATES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate dopaminergic_therapy_response
    (slot initial_normal_recovery (type SYMBOL)
        (allowed-symbols Y N))
    (slot treatment_change_documented (type SYMBOL)
        (allowed-symbols Y N))
    (slot treatment_change_direction (type SYMBOL)
        (allowed-symbols increase decrease none))
    (slot updrs_before (type INTEGER SYMBOL)
        (allowed-symbols NA))
    (slot updrs_after (type INTEGER SYMBOL)
        (allowed-symbols NA))
    (slot marked_subjective_response (type SYMBOL)
        (allowed-symbols Y N))
    (slot marked_on_off_fluctuation (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate levodopa_dyskinesia
    (slot present (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate limb_rest_tremor
    (slot present (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate olfactory_mibg
    (slot olfactory_loss (type SYMBOL)
        (allowed-symbols Y N NA))
    (slot mibg_denervation (type SYMBOL)
        (allowed-symbols Y N NA)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ABSOLUTE EXCLUSION TEMPLATES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate cerebellar_abnormalities
    (slot result (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate gaze_exam
    (slot downward_gaze_palsy (type SYMBOL)
        (allowed-symbols Y N))
    (slot slow_downward_saccades (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate cognitive_diagnosis
    (slot bvftd (type SYMBOL)
        (allowed-symbols Y N))
    (slot bvftd_symptom_years (type INTEGER SYMBOL)
        (allowed-symbols NA))
    (slot ppa (type SYMBOL)
        (allowed-symbols Y N))
    (slot ppa_symptom_years (type INTEGER SYMBOL)
        (allowed-symbols NA)))

(deftemplate lower_limb_restricted
    (slot lower_limb_only (type SYMBOL)
        (allowed-symbols Y N))
    (slot symptom_years (type INTEGER SYMBOL)
        (allowed-symbols NA)))

(deftemplate medication_history
    (slot dopamine_blocker_or_depleter (type SYMBOL)
        (allowed-symbols Y N))
    (slot drug_consistent_parkinsonism (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate high_dose_levodopa_response
    (slot adequate_high_dose_trial (type SYMBOL)
        (allowed-symbols Y N))
    (slot response_high_dose (type SYMBOL)
        (allowed-symbols Y N NA))
    (slot moderate_or_greater_severity (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate cortical_exam
    (slot cortical_sensory_loss (type SYMBOL)
        (allowed-symbols Y N))
    (slot limb_ideomotor_apraxia (type SYMBOL)
        (allowed-symbols Y N))
    (slot progressive_aphasia (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate dat_imaging
    (slot result (type SYMBOL)
        (allowed-symbols normal abnormal NA)))

(deftemplate alternative_condition
    (slot existence (type SYMBOL)
        (allowed-symbols Y N)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; RED FLAG TEMPLATES
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate gait_impairment_progression
    (slot gait_impairment_regular_wheelchair (type SYMBOL)
        (allowed-symbols Y N))
    (slot symptom_years (type INTEGER SYMBOL)
        (allowed-symbols NA)))

(deftemplate motor_progression
    (slot no_motor_progression (type SYMBOL)
        (allowed-symbols Y N))
    (slot stability_due_to_treatment (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate early_bulbar_dysfunction
    (slot severe_dysphonia_or_dysarthria (type SYMBOL)
        (allowed-symbols Y N))
    (slot severe_dysphagia (type SYMBOL)
        (allowed-symbols Y N))
    (slot symptom_years (type INTEGER SYMBOL)
        (allowed-symbols NA)))

(deftemplate respiratory_dysfunction
    (slot present (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate severe_autonomic_failure
    (slot orthostatic_hypotension (type SYMBOL)
        (allowed-symbols Y N))
    (slot alternative_cause (type SYMBOL)
        (allowed-symbols Y N))
    (slot severe_urinary_retention_incontinence (type SYMBOL)
        (allowed-symbols Y N))
    (slot symptom_years_bp (type INTEGER SYMBOL)
        (allowed-symbols NA))
    (slot symptom_years_urinary (type INTEGER SYMBOL)
        (allowed-symbols NA)))

(deftemplate recurrent_falls
    (slot falls_per_year_imbalance (type INTEGER))
    (slot symptom_years (type INTEGER SYMBOL)
        (allowed-symbols NA)))

(deftemplate anterocollis_contractures
    (slot disproportionate_anterocollis (type SYMBOL)
        (allowed-symbols Y N))
    (slot contractures (type SYMBOL)
        (allowed-symbols Y N))
    (slot symptom_years (type INTEGER SYMBOL)
        (allowed-symbols NA)))

(deftemplate nonmotor_features
    (slot any_common_nonmotor_feature (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate unexplained_pyramidal_signs
    (slot present (type SYMBOL)
        (allowed-symbols Y N)))

(deftemplate symmetric_parkinsonism
    (slot bilateral_onset (type SYMBOL)
        (allowed-symbols Y N))
    (slot side_predominance_reported (type SYMBOL)
        (allowed-symbols Y N))
    (slot side_predominance_examined (type SYMBOL)
        (allowed-symbols Y N)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; INFERRED CRITERION RESULTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate criterion_result
    (slot category (type SYMBOL)
        (allowed-symbols parkinsonism supportive exclusion redflag))
    (slot name (type SYMBOL))
    (slot meet (type SYMBOL)
        (allowed-symbols Y N NA)))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; PARKINSONISM: INPUT AND INFERENCE
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(defrule reading_parkinsonism_input
    =>
    (printout t crlf "=== PARKINSONISM ===" crlf)
    (printout t "Does the patient have bradykinesia (Y/N)? ")
    (bind ?b (read))
    (printout t "Does the patient have rigidity (Y/N)? ")
    (bind ?r (read))
    (printout t "Does the patient have rest tremor (Y/N)? ")
    (bind ?t (read))
    (assert (motor_symptoms
            (bradykinesia ?b)
            (rigidity ?r)
            (rest_tremor ?t)))

    (printout t "How many years have passed since the onset of motor symptoms (integer years)? ")
    (bind ?duration (read))
    (assert (disease_history
            (onset_years ?duration)))
)

(defrule check_parkinsonism_y
    (logical
        (or
            (motor_symptoms (bradykinesia Y) (rigidity Y))
            (motor_symptoms (bradykinesia Y) (rigidity N) (rest_tremor Y))))
    =>
    (printout t crlf "Parkinsonism: MET. Proceeding to check absolute exclusion criteria." crlf)
    (assert (criterion_result (category parkinsonism) (name core) (meet Y))))

(defrule check_parkinsonism_n
    (logical
        (or
            (motor_symptoms (bradykinesia N))
            (motor_symptoms (bradykinesia Y) (rigidity N) (rest_tremor N))))
    =>
    (printout t crlf "Parkinsonism: NOT MET. Does not meet MDS clinical diagnostic criteria for PD. Assessment stopped." crlf)
    (assert (criterion_result (category parkinsonism) (name core) (meet N)))
    (assert (final_diagnosis not_pd)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ABSOLUTE EXCLUSIONS: INPUT AND INFERENCE
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule reading_exclusion_input
    (criterion_result (category parkinsonism) (name core) (meet Y))
    =>
    (printout t crlf "=== ABSOLUTE EXCLUSION CRITERIA ===" crlf)

    (printout t "Does the patient have unequivocal cerebellar abnormalities, such as cerebellar gait, limb ataxia, or cerebellar oculomotor abnormalities (Y/N)? ")
    (bind ?abnormalities (read))
    (assert (cerebellar_abnormalities
            (result ?abnormalities)))

    (printout t "Does the patient have downward vertical supranuclear gaze palsy (Y/N)? ")
    (bind ?palsy (read))
    (printout t "Does the patient have selective slowing of downward vertical saccades (Y/N)? ")
    (bind ?saccades (read))
    (assert (gaze_exam
            (downward_gaze_palsy ?palsy)
            (slow_downward_saccades ?saccades)))

    (printout t "Has the patient been diagnosed with probable behavioral variant frontotemporal dementia (bvFTD) (Y/N)? ")
    (bind ?ftd (read))
    (bind ?ftd_years NA)
    (if (eq ?ftd Y)
        then
            (printout t "How many years ago was bvFTD diagnosed (integer years)? ")
            (bind ?ftd_years (read)))
    (printout t "Has the patient been diagnosed with primary progressive aphasia (PPA) (Y/N)? ")
    (bind ?ppa (read))
    (bind ?ppa_years NA)
    (if (eq ?ppa Y)
        then
            (printout t "How many years ago was PPA diagnosed (integer years)? ")
            (bind ?ppa_years (read)))
    (assert (cognitive_diagnosis
            (bvftd ?ftd)
            (bvftd_symptom_years ?ftd_years)
            (ppa ?ppa)
            (ppa_symptom_years ?ppa_years)))

    (printout t "Have the patient's parkinsonian features been restricted exclusively to the lower limbs (Y/N)? ")
    (bind ?lower (read))
    (bind ?lower_years NA)
    (if (eq ?lower Y)
        then
            (printout t "For how many years have parkinsonian features remained restricted to the lower limbs (integer years)? ")
            (bind ?lower_years (read)))
    (assert (lower_limb_restricted
            (lower_limb_only ?lower)
            (symptom_years ?lower_years)))

    (printout t "Has the patient taken dopamine receptor-blocking or dopamine-depleting medications (Y/N)? ")
    (bind ?blocker (read))
    (bind ?drug_link N)
    (if (eq ?blocker Y)
        then
            (printout t "Are the medication dose and time-course consistent with drug-induced parkinsonism (Y/N)? ")
            (bind ?drug_link (read)))
    (assert (medication_history
            (dopamine_blocker_or_depleter ?blocker)
            (drug_consistent_parkinsonism ?drug_link)))

    (printout t "Has the patient actually received a sufficiently high daily dose of levodopa (at least 600 mg/day) for response assessment (Y/N)? ")
    (bind ?adequate_trial (read))
    (bind ?response NA)
    (if (eq ?adequate_trial Y)
        then
            (printout t "Has the patient shown observable response to that high-dose levodopa treatment (Y/N)? ")
            (bind ?response (read)))
    (printout t "Has the disease reached at least moderate severity (Y/N)? ")
    (bind ?severity (read))
    (assert (high_dose_levodopa_response
            (adequate_high_dose_trial ?adequate_trial)
            (response_high_dose ?response)
            (moderate_or_greater_severity ?severity)))

    (printout t "Does the patient have unequivocal cortical sensory loss (Y/N)? ")
    (bind ?sensory (read))
    (printout t "Does the patient have clear limb ideomotor apraxia (Y/N)? ")
    (bind ?apraxia (read))
    (printout t "Does the patient have progressive aphasia (Y/N)? ")
    (bind ?aphasia (read))
    (assert (cortical_exam
            (cortical_sensory_loss ?sensory)
            (limb_ideomotor_apraxia ?apraxia)
            (progressive_aphasia ?aphasia)))

    (printout t "What is the result of presynaptic dopaminergic functional imaging (normal/abnormal/NA; NA means not performed)? ")
    (bind ?dat (read))
    (assert (dat_imaging (result ?dat)))

    (printout t "Is there an alternative condition that plausibly explains the parkinsonism, or is another syndrome considered more likely than PD (Y/N)? ")
    (bind ?alternative (read))
    (assert (alternative_condition (existence ?alternative)))
)

(defrule exclusion_e1_y
    (logical
        (cerebellar_abnormalities (result Y)))
    =>
    (assert (criterion_result (category exclusion) (name e1) (meet Y))))

(defrule exclusion_e1_n
    (logical
        (cerebellar_abnormalities (result N)))
    =>
    (assert (criterion_result (category exclusion) (name e1) (meet N))))

(defrule exclusion_e2_y
    (logical
        (or
            (gaze_exam (downward_gaze_palsy Y))
            (gaze_exam (downward_gaze_palsy N) (slow_downward_saccades Y))))
    =>
    (assert (criterion_result (category exclusion) (name e2) (meet Y))))

(defrule exclusion_e2_n
    (logical
        (gaze_exam (downward_gaze_palsy N) (slow_downward_saccades N)))
    =>
    (assert (criterion_result (category exclusion) (name e2) (meet N))))

(defrule exclusion_e3
    (logical
        (cognitive_diagnosis
            (bvftd ?b)
            (bvftd_symptom_years ?by)
            (ppa ?p)
            (ppa_symptom_years ?py))
        (disease_history
            (onset_years ?d)))
    =>
    (if (or (and (eq ?b Y) (numberp ?by) (<= (- ?d ?by) 5))
            (and (eq ?p Y) (numberp ?py) (<= (- ?d ?py) 5)))
        then
            (assert (criterion_result (category exclusion) (name e3) (meet Y)))
        else
            (assert (criterion_result (category exclusion) (name e3) (meet N)))))

(defrule exclusion_e4
    (logical
        (lower_limb_restricted
            (lower_limb_only ?l)
            (symptom_years ?s)))
    =>
    (if (and (eq ?l Y) (numberp ?s) (> ?s 3))
        then
            (assert (criterion_result (category exclusion) (name e4) (meet Y)))
        else
            (assert (criterion_result (category exclusion) (name e4) (meet N)))))

(defrule exclusion_e5_y
    (logical
        (medication_history (dopamine_blocker_or_depleter Y) (drug_consistent_parkinsonism Y)))
    =>
    (assert (criterion_result (category exclusion) (name e5) (meet Y))))

(defrule exclusion_e5_n
    (logical
        (or
            (medication_history (dopamine_blocker_or_depleter N))
            (medication_history (dopamine_blocker_or_depleter Y) (drug_consistent_parkinsonism N))))
    =>
    (assert (criterion_result (category exclusion) (name e5) (meet N))))

(defrule exclusion_e6_y
    (logical
        (high_dose_levodopa_response
            (adequate_high_dose_trial Y)
            (response_high_dose N)
            (moderate_or_greater_severity Y)))
    =>
    (assert (criterion_result (category exclusion) (name e6) (meet Y))))

(defrule exclusion_e6_n
    (logical
        (or
            (high_dose_levodopa_response (adequate_high_dose_trial N))
            (high_dose_levodopa_response (adequate_high_dose_trial Y) (response_high_dose Y))
            (high_dose_levodopa_response (adequate_high_dose_trial Y) (response_high_dose N) (moderate_or_greater_severity N))))
    =>
    (assert (criterion_result (category exclusion) (name e6) (meet N))))

(defrule exclusion_e7_y
    (logical
        (or
            (cortical_exam (cortical_sensory_loss Y))
            (cortical_exam (cortical_sensory_loss N) (limb_ideomotor_apraxia Y))
            (cortical_exam (cortical_sensory_loss N) (limb_ideomotor_apraxia N) (progressive_aphasia Y))))
    =>
    (assert (criterion_result (category exclusion) (name e7) (meet Y))))

(defrule exclusion_e7_n
    (logical
        (cortical_exam (cortical_sensory_loss N) (limb_ideomotor_apraxia N) (progressive_aphasia N)))
    =>
    (assert (criterion_result (category exclusion) (name e7) (meet N))))

(defrule exclusion_e8_y
    (logical
        (dat_imaging (result normal)))
    =>
    (assert (criterion_result (category exclusion) (name e8) (meet Y))))

(defrule exclusion_e8_n
    (logical
        (dat_imaging (result abnormal)))
    =>
    (assert (criterion_result (category exclusion) (name e8) (meet N))))

(defrule exclusion_e8_na
    (logical
        (dat_imaging (result NA)))
    =>
    (assert (criterion_result (category exclusion) (name e8) (meet NA)))) ;the only exclusion criterion that NA might apear in

(defrule exclusion_e9_y
    (logical
        (alternative_condition (existence Y)))
    =>
    (assert (criterion_result (category exclusion) (name e9) (meet Y))))

(defrule exclusion_e9_n
    (logical
        (alternative_condition (existence N)))
    =>
    (assert (criterion_result (category exclusion) (name e9) (meet N))))

(defrule summarize_exclusions
    (logical
        (criterion_result (category parkinsonism) (name core) (meet Y))
        (criterion_result (category exclusion) (name e1) (meet ?e1))
        (criterion_result (category exclusion) (name e2) (meet ?e2))
        (criterion_result (category exclusion) (name e3) (meet ?e3))
        (criterion_result (category exclusion) (name e4) (meet ?e4))
        (criterion_result (category exclusion) (name e5) (meet ?e5))
        (criterion_result (category exclusion) (name e6) (meet ?e6))
        (criterion_result (category exclusion) (name e7) (meet ?e7))
        (criterion_result (category exclusion) (name e8) (meet ?e8))
        (criterion_result (category exclusion) (name e9) (meet ?e9)))
    =>
    (printout t crlf "Absolute exclusions met:" crlf)
    (bind ?positive (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category exclusion) (eq ?f:meet Y)))))
    (if (eq ?e1 Y) then (printout t "  E1: Cerebellar abnormalities" crlf))
    (if (eq ?e2 Y) then (printout t "  E2: Downward gaze or saccade abnormalities" crlf))
    (if (eq ?e3 Y) then (printout t "  E3: Early bvFTD/PPA" crlf))
    (if (eq ?e4 Y) then (printout t "  E4: Lower-limb-only parkinsonism >3 years" crlf))
    (if (eq ?e5 Y) then (printout t "  E5: Drug-induced parkinsonism" crlf))
    (if (eq ?e6 Y) then (printout t "  E6: High-dose levodopa nonresponse" crlf))
    (if (eq ?e7 Y) then (printout t "  E7: Cortical abnormalities" crlf))
    (if (eq ?e8 Y) then (printout t "  E8: Normal presynaptic dopaminergic imaging" crlf))
    (if (eq ?e9 Y) then (printout t "  E9: Alternative diagnosis" crlf))
    (if (> ?positive 0)
        then
            (printout t "Absolute exclusion met (" ?positive "). Does not meet MDS clinical diagnostic criteria for PD. Assessment stopped." crlf)
            (assert (final_diagnosis not_pd))
        else
            (assert (no_exclusion_met))
            (printout t "No absolute exclusion criteria identified." crlf)
            (printout t "Proceeding to supportive criteria." crlf))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; SUPPORTIVE CRITERIA: INPUT AND INFERENCE
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule reading_supportive_input
    (no_exclusion_met)
    =>
    (printout t crlf "=== SUPPORTIVE CRITERIA ===" crlf)

    (printout t "Did the patient return to normal or near-normal function during initial dopaminergic treatment (Y/N)? ")
    (bind ?recovery (read))

    (printout t "Has the patient's dopaminergic treatment or dosage been changed (Y/N)? ")
    (bind ?change (read)) 

    (bind ?increase none); provide a default value in case ?change is N
    (bind ?before NA)
    (bind ?after NA)
    (bind ?subjective N)

    (if (eq ?change Y)
        then
            (printout t "Is it a dosage increase or decrease (increase/decrease)? ")
            (bind ?increase (read))

            (printout t "Enter the UPDRS III score before the dosage change (Enter NA if unavailable): ")
            (bind ?before (read))

            (printout t "Enter the UPDRS III score after the dosage change (Enter NA if unavailable): ")
            (bind ?after (read))

            (printout t "Is there a clearly documented history from a reliable patient or caregiver of marked motor improvement with dose increases or marked worsening with dose decreases (Y/N)? ")
            (bind ?subjective (read)))

    (printout t "Has the patient experienced unequivocal and marked ON/OFF motor fluctuations and have predictable end-of-dose wearing off (Y/N)? ")
    (bind ?onoff (read))

    (assert (dopaminergic_therapy_response
            (initial_normal_recovery ?recovery)
            (treatment_change_documented ?change)
            (treatment_change_direction ?increase)
            (updrs_before ?before)
            (updrs_after ?after)
            (marked_subjective_response ?subjective)
            (marked_on_off_fluctuation ?onoff)))

    (printout t "Has the patient developed levodopa-induced dyskinesia (Y/N)? ")
    (bind ?dyskinesia (read))

    (printout t "Has rest tremor of a limb been documented on current or past clinical examination (Y/N)? ")
    (bind ?limb_tremor (read))

    (printout t "Does the patient have documented olfactory loss (Y/N/NA)? ")
    (bind ?olfactory (read))

    (printout t "Does cardiac MIBG scintigraphy show sympathetic denervation (Y/N/NA)? ")
    (bind ?mibg (read))

    (assert (levodopa_dyskinesia (present ?dyskinesia)))
    (assert (limb_rest_tremor (present ?limb_tremor)))
    (assert (olfactory_mibg
            (olfactory_loss ?olfactory)
            (mibg_denervation ?mibg)))
)

(defrule supportive_s1
    (logical
        (dopaminergic_therapy_response
            (initial_normal_recovery ?recovery)
            (treatment_change_documented ?change)
            (treatment_change_direction ?direction)
            (updrs_before ?before)
            (updrs_after ?after)
            (marked_subjective_response ?subjective)
            (marked_on_off_fluctuation ?onoff)))
    =>
    (if (or (eq ?recovery Y)
            (and (eq ?change Y) (eq ?subjective Y))
            (and (eq ?change Y) (eq ?direction increase) (numberp ?before) (numberp ?after) (< ?after (* 0.7 ?before)))
            (and (eq ?change Y) (eq ?direction decrease) (numberp ?before) (numberp ?after) (> ?after (* 1.3 ?before)))
            (eq ?onoff Y))
        then
            (assert (criterion_result (category supportive) (name s1) (meet Y)))
        else
            (assert (criterion_result (category supportive) (name s1) (meet N)))))

(defrule supportive_s2_y
    (logical
        (levodopa_dyskinesia (present Y)))
    =>
    (assert (criterion_result (category supportive) (name s2) (meet Y))))

(defrule supportive_s2_n
    (logical
        (levodopa_dyskinesia (present N)))
    =>
    (assert (criterion_result (category supportive) (name s2) (meet N))))

(defrule supportive_s3_y
    (logical
        (limb_rest_tremor (present Y)))
    =>
    (assert (criterion_result (category supportive) (name s3) (meet Y))))

(defrule supportive_s3_n
    (logical
        (limb_rest_tremor (present N)))
    =>
    (assert (criterion_result (category supportive) (name s3) (meet N))))

(defrule supportive_s4_y
    (logical
        (or
            (olfactory_mibg (olfactory_loss Y))
            (olfactory_mibg (olfactory_loss N|NA) (mibg_denervation Y))))
    =>
    (assert (criterion_result (category supportive) (name s4) (meet Y))))

(defrule supportive_s4_n
    (logical
        (olfactory_mibg (olfactory_loss N) (mibg_denervation N)))
    =>
    (assert (criterion_result (category supportive) (name s4) (meet N))))

(defrule supportive_s4_na
    (logical
        (or
            (olfactory_mibg (olfactory_loss NA) (mibg_denervation N|NA))
            (olfactory_mibg (olfactory_loss N) (mibg_denervation NA))))
    =>
    (assert (criterion_result (category supportive) (name s4) (meet NA))))

(defrule summarize_supportive
    (logical
    	  (no_exclusion_met)
        (criterion_result (category supportive) (name s1) (meet ?s1))
        (criterion_result (category supportive) (name s2) (meet ?s2))
        (criterion_result (category supportive) (name s3) (meet ?s3))
        (criterion_result (category supportive) (name s4) (meet ?s4)))
    =>
    (bind ?positive (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category supportive) (eq ?f:meet Y)))))
    (bind ?missing (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category supportive) (eq ?f:meet NA)))))
    (printout t crlf "Supportive criteria met")
    (if (> ?positive 0) then (printout t " (" ?positive "/4)"))
    (printout t ":" crlf)
    (if (> ?positive 0)
        then
            (if (eq ?s1 Y) then (printout t "  S1: Marked dopaminergic response" crlf))
            (if (eq ?s2 Y) then (printout t "  S2: Levodopa-induced dyskinesia" crlf))
            (if (eq ?s3 Y) then (printout t "  S3: Documented limb rest tremor" crlf))
            (if (eq ?s4 Y) then (printout t "  S4: Olfactory loss or MIBG denervation" crlf))
        else
            (printout t "  No supportive criteria are met." crlf))
    (if (> ?missing 0)
        then
            (printout t "unclear: " ?missing crlf)
            (if (eq ?s1 NA) then (printout t "  S1: Marked dopaminergic response" crlf))
            (if (eq ?s2 NA) then (printout t "  S2: Levodopa-induced dyskinesia" crlf))
            (if (eq ?s3 NA) then (printout t "  S3: Documented limb rest tremor" crlf))
            (if (eq ?s4 NA) then (printout t "  S4: Olfactory loss or MIBG denervation" crlf)))
    (assert (supportive_complete))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; RED FLAGS: INPUT AND INFERENCE
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule reading_redflag_input
    (supportive_complete)
    =>
    (printout t crlf "=== RED FLAGS ===" crlf)

    (printout t "Does the patient regularly need a wheelchair because of rapid progression of gait impairment (Y/N)? ")
    (bind ?gait (read))
    (bind ?wheel_years NA)
    (if (eq ?gait Y) then
            (printout t "How many years ago did regular wheelchair use begin due to gait impairment (integer years)? ")
            (bind ?wheel_years (read)))
    (assert (gait_impairment_progression (gait_impairment_regular_wheelchair ?gait) (symptom_years ?wheel_years)))

    (printout t "Has there been absolutely no progression of motor signs for at least five years (Y/N)? ")
    (bind ?stable (read))
    (printout t "Is this stability related to treatment (Y/N)? ")
    (bind ?related (read))
    (assert (motor_progression (no_motor_progression ?stable) (stability_due_to_treatment ?related)))

    (printout t "Did severe dysphonia or dysarthria occur (Y/N)? ")
    (bind ?voice (read))
    (printout t "Did severe dysphagia occur (Y/N)? ")
    (bind ?swallow (read))
    (bind ?bulbar_years NA)
    (if (or (eq ?voice Y) (eq ?swallow Y)) then
            (printout t "How many years ago did the qualifying severe bulbar symptom first appear (integer years)? ")
            (bind ?bulbar_years (read)))
    (assert (early_bulbar_dysfunction (severe_dysphonia_or_dysarthria ?voice) (severe_dysphagia ?swallow) (symptom_years ?bulbar_years)))

    (printout t "Does the patient have inspiratory stridor or frequent inspiratory sighs (Y/N)? ")
    (bind ?stridor (read))
    (assert (respiratory_dysfunction (present ?stridor)))

    (printout t "Did systolic BP fall >=30 mmHg OR diastolic BP fall >=15 mmHg within 3 minutes of standing (Y/N)? ")
    (bind ?bp (read))
    (bind ?cause N)
    (bind ?bp_years NA)
    (if (eq ?bp Y) then
            (printout t "Could dehydration, medications or another condition explain the BP drop (Y/N)? ")
            (bind ?cause (read))
            (printout t "How many years ago did this qualifying BP abnormality first appear (integer years)? ")
            (bind ?bp_years (read)))
    (printout t "Does the patient have severe urinary retention or incontinence (Y/N)? ")
    (printout t "Note: Exclude functional or longstanding mild stress incontinence in women; male retention must not be due to prostate disease and must be associated with erectile dysfunction." crlf)
    (bind ?urinary (read))
    (bind ?urinary_years NA)
    (if (eq ?urinary Y) then
            (printout t "How many years ago did qualifying severe urinary dysfunction first appear (integer years)? ")
            (bind ?urinary_years (read)))
    (assert (severe_autonomic_failure (orthostatic_hypotension ?bp) (alternative_cause ?cause) (severe_urinary_retention_incontinence ?urinary) (symptom_years_bp ?bp_years) (symptom_years_urinary ?urinary_years)))

    (printout t "How many imbalance-related falls occur per year (integer)? ")
    (bind ?falls (read))
    (bind ?falls_years NA)
    (if (> ?falls 1) then
            (printout t "How many years ago did recurrent balance-related falls begin (integer years)? ")
            (bind ?falls_years (read)))
    (assert (recurrent_falls (falls_per_year_imbalance ?falls) (symptom_years ?falls_years)))

    (printout t "Does the patient have disproportionate anterocollis (Y/N)? ")
    (bind ?antero (read))
    (printout t "Does the patient have hand or foot contractures (Y/N)? ")
    (bind ?contract (read))
    (bind ?contract_years NA)
    (if (or (eq ?antero Y) (eq ?contract Y)) then
            (printout t "How many years ago did these qualifying abnormalities first occur (integer years)? ")
            (bind ?contract_years (read)))
    (assert (anterocollis_contractures (disproportionate_anterocollis ?antero) (contractures ?contract) (symptom_years ?contract_years)))

    (printout t "Does the patient have any common nonmotor features of PD (Y/N)? ")
    (bind ?nonmotor (read))
    (assert (nonmotor_features (any_common_nonmotor_feature ?nonmotor)))

    (printout t "Does the patient have unexplained pyramidal tract signs (Y/N)? ")
    (bind ?pyramidal (read))
    (assert (unexplained_pyramidal_signs (present ?pyramidal)))

    (printout t "Were parkinsonian features bilateral (Y/N)? ")
    (bind ?bilateral (read))
    (printout t "Has a side predominance ever been reported by patient/caregiver (Y/N)? ")
    (bind ?reported (read))
    (printout t "Has a side predominance ever been observed in objective examinations (Y/N)? ")
    (bind ?examined (read))
    (assert (symmetric_parkinsonism (bilateral_onset ?bilateral) (side_predominance_reported ?reported) (side_predominance_examined ?examined)))
)

(defrule redflag_r1
    (logical
        (gait_impairment_progression
            (gait_impairment_regular_wheelchair ?g)
            (symptom_years ?s))
        (disease_history
            (onset_years ?d)))
    =>
    (if (and (eq ?g Y) (numberp ?s) (<= (- ?d ?s) 5))
        then
            (assert (criterion_result (category redflag) (name r1) (meet Y)))
        else
            (assert (criterion_result (category redflag) (name r1) (meet N)))))

(defrule redflag_r2
    (logical
        (motor_progression
            (no_motor_progression ?p)
            (stability_due_to_treatment ?t)))
    =>
    (if (and (eq ?p Y) (eq ?t N))
        then
            (assert (criterion_result (category redflag) (name r2) (meet Y)))
        else
            (assert (criterion_result (category redflag) (name r2) (meet N)))))

(defrule redflag_r3
    (logical
        (early_bulbar_dysfunction
            (severe_dysphonia_or_dysarthria ?dys)
            (severe_dysphagia ?sw)
            (symptom_years ?s))
        (disease_history
            (onset_years ?d)))
    =>
    (if (and (or (eq ?dys Y) (eq ?sw Y)) (numberp ?s) (<= (- ?d ?s) 5))
        then
            (assert (criterion_result (category redflag) (name r3) (meet Y)))
        else
            (assert (criterion_result (category redflag) (name r3) (meet N)))))

(defrule redflag_r4_y
    (logical
        (respiratory_dysfunction (present Y)))
    =>
    (assert (criterion_result (category redflag) (name r4) (meet Y))))

(defrule redflag_r4_n
    (logical
        (respiratory_dysfunction (present N)))
    =>
    (assert (criterion_result (category redflag) (name r4) (meet N))))

(defrule redflag_r5
    (logical
        (severe_autonomic_failure
            (orthostatic_hypotension ?bp)
            (alternative_cause ?cause)
            (severe_urinary_retention_incontinence ?u)
            (symptom_years_bp ?by)
            (symptom_years_urinary ?uy))
        (disease_history
            (onset_years ?d)))
    =>
    (if (or (and (eq ?bp Y) (eq ?cause N) (numberp ?by) (<= (- ?d ?by) 5))
            (and (eq ?u Y) (numberp ?uy) (<= (- ?d ?uy) 5)))
        then
            (assert (criterion_result (category redflag) (name r5) (meet Y)))
        else
            (assert (criterion_result (category redflag) (name r5) (meet N)))))

(defrule redflag_r6
    (logical
        (recurrent_falls
            (falls_per_year_imbalance ?n)
            (symptom_years ?s))
        (disease_history
            (onset_years ?d)))
    =>
    (if (and (> ?n 1) (numberp ?s) (<= (- ?d ?s) 3))
        then
            (assert (criterion_result (category redflag) (name r6) (meet Y)))
        else
            (assert (criterion_result (category redflag) (name r6) (meet N)))))

(defrule redflag_r7
    (logical
        (anterocollis_contractures
            (disproportionate_anterocollis ?a)
            (contractures ?c)
            (symptom_years ?s))
        (disease_history
            (onset_years ?d)))
    =>
    (if (and (or (eq ?a Y) (eq ?c Y)) (numberp ?s) (<= (- ?d ?s) 10))
        then
            (assert (criterion_result (category redflag) (name r7) (meet Y)))
        else
            (assert (criterion_result (category redflag) (name r7) (meet N)))))

(defrule redflag_r8
    (logical
        (nonmotor_features
            (any_common_nonmotor_feature ?n))
        (disease_history
            (onset_years ?d)))
    =>
    (if (and (eq ?n N) (>= ?d 5))
        then
            (assert (criterion_result (category redflag) (name r8) (meet Y)))
        else
            (assert (criterion_result (category redflag) (name r8) (meet N)))))

(defrule redflag_r9_y
    (logical
        (unexplained_pyramidal_signs (present Y)))
    =>
    (assert (criterion_result (category redflag) (name r9) (meet Y))))

(defrule redflag_r9_n
    (logical
        (unexplained_pyramidal_signs (present N)))
    =>
    (assert (criterion_result (category redflag) (name r9) (meet N))))

(defrule redflag_r10_y
    (logical
        (symmetric_parkinsonism (bilateral_onset Y) (side_predominance_reported N) (side_predominance_examined N)))
    =>
    (assert (criterion_result (category redflag) (name r10) (meet Y))))

(defrule redflag_r10_n
    (logical
        (or
            (symmetric_parkinsonism (bilateral_onset N))
            (symmetric_parkinsonism (bilateral_onset Y) (side_predominance_reported Y))
            (symmetric_parkinsonism (bilateral_onset Y) (side_predominance_reported N) (side_predominance_examined Y))))
    =>
    (assert (criterion_result (category redflag) (name r10) (meet N))))

(defrule summarize_redflags
    (logical
        (no_exclusion_met)
        (supportive_complete)
        (criterion_result (category redflag) (name r1) (meet ?r1))
        (criterion_result (category redflag) (name r2) (meet ?r2))
        (criterion_result (category redflag) (name r3) (meet ?r3))
        (criterion_result (category redflag) (name r4) (meet ?r4))
        (criterion_result (category redflag) (name r5) (meet ?r5))
        (criterion_result (category redflag) (name r6) (meet ?r6))
        (criterion_result (category redflag) (name r7) (meet ?r7))
        (criterion_result (category redflag) (name r8) (meet ?r8))
        (criterion_result (category redflag) (name r9) (meet ?r9))
        (criterion_result (category redflag) (name r10) (meet ?r10)))
    =>
    (bind ?rf_positive (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category redflag) (eq ?f:meet Y)))))
    (printout t crlf "Red flag criteria met")
    (if (> ?rf_positive 0) then (printout t " (" ?rf_positive "/10)"))
    (printout t ":" crlf)
    (if (> ?rf_positive 0)
        then
            (if (eq ?r1 Y) then (printout t "  R1: Rapid gait impairment / wheelchair dependence" crlf))
            (if (eq ?r2 Y) then (printout t "  R2: No motor progression for five years" crlf))
            (if (eq ?r3 Y) then (printout t "  R3: Early severe bulbar dysfunction" crlf))
            (if (eq ?r4 Y) then (printout t "  R4: Inspiratory respiratory dysfunction" crlf))
            (if (eq ?r5 Y) then (printout t "  R5: Early severe autonomic failure" crlf))
            (if (eq ?r6 Y) then (printout t "  R6: Early recurrent falls" crlf))
            (if (eq ?r7 Y) then (printout t "  R7: Anterocollis or contractures" crlf))
            (if (eq ?r8 Y) then (printout t "  R8: Absent common nonmotor features" crlf))
            (if (eq ?r9 Y) then (printout t "  R9: Unexplained pyramidal tract signs" crlf))
            (if (eq ?r10 Y) then (printout t "  R10: Bilateral symmetric parkinsonism" crlf))
        else
            (printout t "  No red flags are met." crlf))
    (assert (redflag_complete))
)

(defrule final_diagnostic_classification
    (logical
        (no_exclusion_met)
        (supportive_complete)
        (redflag_complete))
    =>
    (bind ?rf_positive (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category redflag) (eq ?f:meet Y)))))
    (bind ?supportive (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category supportive) (eq ?f:meet Y)))))
    (bind ?supportive_missing (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category supportive) (eq ?f:meet NA)))))
    (bind ?exclusion_missing (length$ (find-all-facts ((?f criterion_result)) (and (eq ?f:category exclusion) (neq ?f:name e8) (eq ?f:meet NA)))))

    (printout t crlf "========= FINAL DIAGNOSIS =========" crlf)

    (if (and (= ?rf_positive 0) (>= ?supportive 2))
        then
            (assert (final_diagnosis established))
            (printout t "Clinically Established PD" crlf)
        else
            (if (and (<= ?rf_positive 2) (>= ?supportive ?rf_positive))
                then
                    (assert (final_diagnosis probable))
                    (printout t "Clinically Probable PD" crlf)
                else
                    (assert (final_diagnosis not_pd))
                    (printout t "Does not meet MDS clinical diagnostic criteria for PD." crlf)))

   ; Check whether missing supportive criteria could change the result.
   ; With no red flags and fewer than 2 supportive criteria, the result is Probable PD.
   ; If unclear supportive criteria could bring the total to 2 or more, it could become Established PD.
   ; With 1 red flag and no supportive criteria, the result is Does not meet.
   ; If an unclear supportive criterion is met, it could become Probable PD.
   ; With 2 red flags and fewer than 2 supportive criteria, the result is Does not meet.
   ; If unclear supportive criteria could bring the total to 2 or more, it could become Probable PD.
    (bind ?supportive_uncertain
        (or
            (and (= ?rf_positive 0)
                (< ?supportive 2)
                (>= (+ ?supportive ?supportive_missing) 2))
            (and (>= ?rf_positive 1)
                (<= ?rf_positive 2)
                (< ?supportive ?rf_positive)
                (>= (+ ?supportive ?supportive_missing) ?rf_positive))))

    (if (or ?supportive_uncertain (> ?exclusion_missing 0))
        then
            (printout t "Note: Some criteria remain unassessed. The classification is provisional and requires further verification." crlf))
)
