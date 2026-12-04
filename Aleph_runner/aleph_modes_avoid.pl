:- modeh(1,avoid(+vessel,-vessel,#risk_type)).

% Raw facts
%:- modeb(*,sector(+vessel,-vessel,#sector_value)).
%:- modeb(*,sector(-vessel,+vessel,#sector_value)).
:- modeb(1,sector(+vessel,+vessel,#sector_value)).
%:- modeb(*,range(+vessel,-vessel,#range_level)).
:- modeb(1,range(+vessel,+vessel,#range_level)).
%:- modeb(*,dcpa(+vessel,-vessel,#dcpa_level)).
:- modeb(1,dcpa(+vessel,+vessel,#dcpa_level)).
%:- modeb(*,tcpa(+vessel,-vessel,#tcpa_level)).
:- modeb(1,tcpa(+vessel,+vessel,#tcpa_level)).

% Geometric relations
%:- modeb(*,arc_overtaking(+vessel,-vessel)).
%:- modeb(*,arc_overtaking(-vessel,+vessel)).
:- modeb(1,arc_overtaking(+vessel,+vessel)).
:- modeb(1,port_forward(+vessel,+vessel)).
:- modeb(1,port_aft(+vessel,+vessel)).
:- modeb(1,starboard_forward(+vessel,+vessel)).
:- modeb(1,starboard_aft(+vessel,+vessel)).
:- modeb(1,port(+vessel,+vessel)).
:- modeb(1,starboard(+vessel,+vessel)).
:- modeb(1,forward(+vessel,+vessel)).
:- modeb(1,aft(+vessel,+vessel)).
:- modeb(1,mutual_ahead(+vessel,+vessel)).

% Ordered threshold comparisons
:- modeb(*,range_gt(+vessel,+vessel,#range_level)).
:- modeb(*,range_ge(+vessel,+vessel,#range_level)).
:- modeb(*,range_lt(+vessel,+vessel,#range_level)).
:- modeb(*,range_le(+vessel,+vessel,#range_level)).
:- modeb(*,dcpa_gt(+vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa_ge(+vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa_lt(+vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa_le(+vessel,+vessel,#dcpa_level)).
:- modeb(*,tcpa_gt(+vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa_ge(+vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa_lt(+vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa_le(+vessel,+vessel,#tcpa_level)).

% Conceptual groupings and collision risk
:- modeb(1,dcpa_unacceptable(+vessel,+vessel)).
:- modeb(1,dcpa_acceptable(+vessel,+vessel)).
:- modeb(1,tcpa_closing(+vessel,+vessel)).
:- modeb(1,actionable_range(+vessel,+vessel)).
:- modeb(1,ample_time(+vessel,+vessel)).
:- modeb(*,collision_risk(+vessel,-vessel)).
:- modeb(1,collision_risk(+vessel,+vessel)).
:- modeb(1,close_quarters_developing(+vessel,+vessel)).
:- modeb(1,close_quarters(+vessel,+vessel)).
:- modeb(1,rule2_extremis(+vessel,+vessel)).

% Encounter, conduct and duty
:- modeb(*,encounter(+vessel,-vessel,#encounter_type)).
:- modeb(*,encounter(+vessel,+vessel,#encounter_type)).
:- modeb(*,encounter_and_conduct(+vessel,-vessel,#encounter_type,#conduct_type)).
:- modeb(*,encounter_and_conduct(+vessel,+vessel,#encounter_type,#conduct_type)).
:- modeb(*,duty(+vessel,-vessel,#duty_type)).
:- modeb(*,duty(+vessel,+vessel,#duty_type)).

% Determinations
:- determination(take_action/3,sector/3).
:- determination(take_action/3,range/3).
:- determination(take_action/3,dcpa/3).
:- determination(take_action/3,tcpa/3).
:- determination(take_action/3,arc_overtaking/2).
:- determination(take_action/3,port_forward/2).
:- determination(take_action/3,port_aft/2).
:- determination(take_action/3,starboard_forward/2).
:- determination(take_action/3,starboard_aft/2).
:- determination(take_action/3,port/2).
:- determination(take_action/3,starboard/2).
:- determination(take_action/3,forward/2).
:- determination(take_action/3,aft/2).
:- determination(take_action/3,mutual_ahead/2).
:- determination(take_action/3,range_gt/3).
:- determination(take_action/3,range_ge/3).
:- determination(take_action/3,range_lt/3).
:- determination(take_action/3,range_le/3).
:- determination(take_action/3,dcpa_gt/3).
:- determination(take_action/3,dcpa_ge/3).
:- determination(take_action/3,dcpa_lt/3).
:- determination(take_action/3,dcpa_le/3).
:- determination(take_action/3,tcpa_gt/3).
:- determination(take_action/3,tcpa_ge/3).
:- determination(take_action/3,tcpa_lt/3).
:- determination(take_action/3,tcpa_le/3).
:- determination(take_action/3,dcpa_unacceptable/2).
:- determination(take_action/3,dcpa_acceptable/2).
:- determination(take_action/3,tcpa_closing/2).
:- determination(take_action/3,actionable_range/2).
:- determination(take_action/3,ample_time/2).
:- determination(take_action/3,collision_risk/2).
:- determination(take_action/3,close_quarters_developing/2).
:- determination(take_action/3,close_quarters/2).
:- determination(take_action/3,rule2_extremis/2).
:- determination(take_action/3,encounter/3).
:- determination(take_action/3,encounter_and_conduct/4).
:- determination(take_action/3,duty/3).


risk_type(no_risk).
risk_type(risk_developing).

risk_type(medium_close).
risk_type(medium_veryclose).
risk_type(medium_critical).

risk_type(short_close).
risk_type(short_veryclose).
risk_type(short_critical).

risk_type(imminent_close).
risk_type(imminent_veryclose).
risk_type(imminent_critical).

:- aleph_set(i,3).
:- aleph_set(clauselength,5).
:- aleph_set(minpos,1).
:- aleph_set(noise,0).

