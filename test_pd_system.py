### Ten synthetic-patient tests for the staged CLIPS PD expert system.

from pathlib import Path
import clips

RULE_FILE = Path(__file__).with_name('rules.clp')
INPUT_RULES = (
    'reading_parkinsonism_input',
    'reading_exclusion_input',
    'reading_supportive_input',
    'reading_redflag_input',
)


def baseline():
    """One fully assessed, uncomplicated synthetic PD candidate (S1=Y, S2=Y)."""
    return {
        'motor_symptoms': '(motor_symptoms (bradykinesia Y) (rigidity Y) (rest_tremor N))',
        'disease_history': '(disease_history (onset_years 4))',
        # E1 through E9
        'cerebellar_abnormalities': '(cerebellar_abnormalities (result N))',
        'gaze_exam': '(gaze_exam (downward_gaze_palsy N) (slow_downward_saccades N))',
        'cognitive_diagnosis': '(cognitive_diagnosis (bvftd N) (bvftd_symptom_years NA) (ppa N) (ppa_symptom_years NA))',
        'lower_limb_restricted': '(lower_limb_restricted (lower_limb_only N) (symptom_years NA))',
        'medication_history': '(medication_history (dopamine_blocker_or_depleter N) (drug_consistent_parkinsonism N))',
        'high_dose_levodopa_response': '(high_dose_levodopa_response (adequate_high_dose_trial Y) (response_high_dose Y) (moderate_or_greater_severity Y))',
        'cortical_exam': '(cortical_exam (cortical_sensory_loss N) (limb_ideomotor_apraxia N) (progressive_aphasia N))',
        'dat_imaging': '(dat_imaging (result abnormal))',
        'alternative_condition': '(alternative_condition (existence N))',
        # S1 through S4
        'dopaminergic_therapy_response': '(dopaminergic_therapy_response (initial_normal_recovery Y) (treatment_change_documented N) (treatment_change_direction none) (updrs_before NA) (updrs_after NA) (marked_subjective_response N) (marked_on_off_fluctuation N))',
        'levodopa_dyskinesia': '(levodopa_dyskinesia (present Y))',
        'limb_rest_tremor': '(limb_rest_tremor (present N))',
        'olfactory_mibg': '(olfactory_mibg (olfactory_loss N) (mibg_denervation N))',
        # R1 through R10
        'gait_impairment_progression': '(gait_impairment_progression (gait_impairment_regular_wheelchair N) (symptom_years NA))',
        'motor_progression': '(motor_progression (no_motor_progression N) (stability_due_to_treatment N))',
        'early_bulbar_dysfunction': '(early_bulbar_dysfunction (severe_dysphonia_or_dysarthria N) (severe_dysphagia N) (symptom_years NA))',
        'respiratory_dysfunction': '(respiratory_dysfunction (present N))',
        'severe_autonomic_failure': '(severe_autonomic_failure (orthostatic_hypotension N) (alternative_cause N) (severe_urinary_retention_incontinence N) (symptom_years_bp NA) (symptom_years_urinary NA))',
        'recurrent_falls': '(recurrent_falls (falls_per_year_imbalance 0) (symptom_years NA))',
        'anterocollis_contractures': '(anterocollis_contractures (disproportionate_anterocollis N) (contractures N) (symptom_years NA))',
        'nonmotor_features': '(nonmotor_features (any_common_nonmotor_feature Y))',
        'unexplained_pyramidal_signs': '(unexplained_pyramidal_signs (present N))',
        'symmetric_parkinsonism': '(symmetric_parkinsonism (bilateral_onset N) (side_predominance_reported Y) (side_predominance_examined Y))',
    }


def make_cases():
    # Change a few facts from the same baseline patient for each case.
    base = baseline()
    # Case 1: no bradykinesia, so stop at the first stage.
    c1 = {'motor_symptoms': '(motor_symptoms (bradykinesia N) (rigidity Y) (rest_tremor N))'}
    # Case 2: E2 is positive, so the later stages are not needed. Later information are removed to see if the structure works well.
    c2 = {k: v for k, v in base.items() if k not in {
        'dopaminergic_therapy_response', 'levodopa_dyskinesia', 'limb_rest_tremor',
        'olfactory_mibg', 'gait_impairment_progression', 'motor_progression',
        'early_bulbar_dysfunction', 'respiratory_dysfunction', 'severe_autonomic_failure',
        'recurrent_falls', 'anterocollis_contractures', 'nonmotor_features',
        'unexplained_pyramidal_signs', 'symmetric_parkinsonism'
    }}
    c2['gaze_exam'] = '(gaze_exam (downward_gaze_palsy Y) (slow_downward_saccades N))'
    # Case 3: two supportive criteria and no red flags.
    c3 = base.copy()
    # Case 4: remove S1 and add one red flag. S2 is still positive.
    c4 = base.copy()
    c4.update({
        'dopaminergic_therapy_response': '(dopaminergic_therapy_response (initial_normal_recovery N) (treatment_change_documented N) (treatment_change_direction none) (updrs_before NA) (updrs_after NA) (marked_subjective_response N) (marked_on_off_fluctuation N))',
        'respiratory_dysfunction': '(respiratory_dysfunction (present Y))',
    })
    # Case 5: no DAT scan was done; the diagnosis should stay established.
    c5 = base.copy()
    c5['dat_imaging'] = '(dat_imaging (result NA))'

    # Case 6: S4 is unclear. One confirmed supportive criterion gives probable PD.
    c6 = c4.copy()
    c6['respiratory_dysfunction'] = '(respiratory_dysfunction (present N))'
    c6['olfactory_mibg'] = '(olfactory_mibg (olfactory_loss NA) (mibg_denervation NA))'
    # Case 7: confirming olfactory loss should raise the result to established PD.
    c7 = c6.copy()
    c7['olfactory_mibg'] = '(olfactory_mibg (olfactory_loss Y) (mibg_denervation NA))'
    # Case 8: S4 is still unclear, but S1 and S2 already support established PD.
    c8 = base.copy()
    c8['olfactory_mibg'] = c6['olfactory_mibg']

    # Case 9: with two red flags, unclear S4 could supply the second supportive criterion.
    c9 = c6.copy()
    c9['respiratory_dysfunction'] = '(respiratory_dysfunction (present Y))'
    c9['unexplained_pyramidal_signs'] = '(unexplained_pyramidal_signs (present Y))'
    # Case 10: confirming S4 now balances both red flags.
    c10 = c9.copy()
    c10['olfactory_mibg'] = c7['olfactory_mibg']
    return [
        ('01 - No parkinsonism (stop)', c1, 'not_pd'),
        ('02 - E2 positive (stop)', c2, 'not_pd'),
        ('03 - S=2, R=0', c3, 'established'),
        ('04 - S=1, R=1', c4, 'probable'),
        ('05 - E8=NA, S=2, R=0', c5, 'established'),
        ('06 - S4=NA, S=1, R=0 (provisional)', c6, 'probable'),
        ('07 - S4=Y, S=2, R=0', c7, 'established'),
        ('08 - S4=NA, S=2, R=0 (no provisional note)', c8, 'established'),
        ('09 - S4=NA, S=1, R=2 (provisional)', c9, 'not_pd'),
        ('10 - S4=Y, S=2, R=2', c10, 'probable'),
    ]


def new_environment():
    env = clips.Environment()
    env.load(str(RULE_FILE))
    for name in INPUT_RULES:
        env.find_rule(name).undefine()
    env.reset()
    return env


def diagnosis_values(env):
    return {str(f).removeprefix('(final_diagnosis ').removesuffix(')')
            for f in env.facts() if f.template.name == 'final_diagnosis'}


def check_case(name, patient, expected):
    print(f'\n\n========== CASE {name} ==========')
    env = new_environment() 
    for fact in patient.values():
        env.assert_string(fact)
        env.run()
    # Compare the diagnosis from CLIPS with the expected answer.
    actual = diagnosis_values(env)
    assert actual == {expected}, f'{name}: expected {expected}, got {sorted(actual)}'
    print(f'PASS: final_diagnosis={expected}')
    return env



if __name__ == '__main__':
    for args in make_cases():
        check_case(*args)
    print('\nALL TESTS PASSED')
