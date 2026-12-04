

:- modeh(1,take_action(+vessel)).

% ========================================================================
% Raw maritime observations
% ========================================================================
:- modeb(*,sector(+vessel,-vessel,#sector_value)).
:- modeb(*,sector(-vessel,+vessel,#sector_value)).
:- modeb(*,sector(+vessel,+vessel,#sector_value)).

:- modeb(*,range(+vessel,-vessel,#range_level)).
:- modeb(*,range(-vessel,+vessel,#range_level)).
:- modeb(*,range(+vessel,+vessel,#range_level)).

:- modeb(*,dcpa(+vessel,-vessel,#dcpa_level)).
:- modeb(*,dcpa(-vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa(+vessel,+vessel,#dcpa_level)).

:- modeb(*,tcpa(+vessel,-vessel,#tcpa_level)).
:- modeb(*,tcpa(-vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa(+vessel,+vessel,#tcpa_level)).

% ========================================================================
% Geometric relations
% ========================================================================
:- modeb(*,arc_overtaking(+vessel,-vessel)).
:- modeb(*,arc_overtaking(-vessel,+vessel)).
:- modeb(1,arc_overtaking(+vessel,+vessel)).

:- modeb(*,port_forward(+vessel,-vessel)).
:- modeb(*,port_forward(-vessel,+vessel)).
:- modeb(1,port_forward(+vessel,+vessel)).

:- modeb(*,port_aft(+vessel,-vessel)).
:- modeb(*,port_aft(-vessel,+vessel)).
:- modeb(1,port_aft(+vessel,+vessel)).

:- modeb(*,starboard_forward(+vessel,-vessel)).
:- modeb(*,starboard_forward(-vessel,+vessel)).
:- modeb(1,starboard_forward(+vessel,+vessel)).

:- modeb(*,starboard_aft(+vessel,-vessel)).
:- modeb(*,starboard_aft(-vessel,+vessel)).
:- modeb(1,starboard_aft(+vessel,+vessel)).

:- modeb(*,port(+vessel,-vessel)).
:- modeb(*,port(-vessel,+vessel)).
:- modeb(1,port(+vessel,+vessel)).

:- modeb(*,starboard(+vessel,-vessel)).
:- modeb(*,starboard(-vessel,+vessel)).
:- modeb(1,starboard(+vessel,+vessel)).

:- modeb(*,forward(+vessel,-vessel)).
:- modeb(*,forward(-vessel,+vessel)).
:- modeb(1,forward(+vessel,+vessel)).

:- modeb(*,aft(+vessel,-vessel)).
:- modeb(*,aft(-vessel,+vessel)).
:- modeb(1,aft(+vessel,+vessel)).

:- modeb(*,mutual_ahead(+vessel,-vessel)).
:- modeb(*,mutual_ahead(-vessel,+vessel)).
:- modeb(1,mutual_ahead(+vessel,+vessel)).

% ========================================================================
% Ordered threshold comparisons
% ========================================================================
:- modeb(*,range_gt(+vessel,-vessel,#range_level)).
:- modeb(*,range_gt(-vessel,+vessel,#range_level)).
:- modeb(*,range_gt(+vessel,+vessel,#range_level)).

:- modeb(*,range_ge(+vessel,-vessel,#range_level)).
:- modeb(*,range_ge(-vessel,+vessel,#range_level)).
:- modeb(*,range_ge(+vessel,+vessel,#range_level)).

:- modeb(*,range_lt(+vessel,-vessel,#range_level)).
:- modeb(*,range_lt(-vessel,+vessel,#range_level)).
:- modeb(*,range_lt(+vessel,+vessel,#range_level)).

:- modeb(*,range_le(+vessel,-vessel,#range_level)).
:- modeb(*,range_le(-vessel,+vessel,#range_level)).
:- modeb(*,range_le(+vessel,+vessel,#range_level)).

:- modeb(*,dcpa_gt(+vessel,-vessel,#dcpa_level)).
:- modeb(*,dcpa_gt(-vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa_gt(+vessel,+vessel,#dcpa_level)).

:- modeb(*,dcpa_ge(+vessel,-vessel,#dcpa_level)).
:- modeb(*,dcpa_ge(-vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa_ge(+vessel,+vessel,#dcpa_level)).

:- modeb(*,dcpa_lt(+vessel,-vessel,#dcpa_level)).
:- modeb(*,dcpa_lt(-vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa_lt(+vessel,+vessel,#dcpa_level)).

:- modeb(*,dcpa_le(+vessel,-vessel,#dcpa_level)).
:- modeb(*,dcpa_le(-vessel,+vessel,#dcpa_level)).
:- modeb(*,dcpa_le(+vessel,+vessel,#dcpa_level)).

:- modeb(*,tcpa_gt(+vessel,-vessel,#tcpa_level)).
:- modeb(*,tcpa_gt(-vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa_gt(+vessel,+vessel,#tcpa_level)).

:- modeb(*,tcpa_ge(+vessel,-vessel,#tcpa_level)).
:- modeb(*,tcpa_ge(-vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa_ge(+vessel,+vessel,#tcpa_level)).

:- modeb(*,tcpa_lt(+vessel,-vessel,#tcpa_level)).
:- modeb(*,tcpa_lt(-vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa_lt(+vessel,+vessel,#tcpa_level)).

:- modeb(*,tcpa_le(+vessel,-vessel,#tcpa_level)).
:- modeb(*,tcpa_le(-vessel,+vessel,#tcpa_level)).
:- modeb(*,tcpa_le(+vessel,+vessel,#tcpa_level)).

% ========================================================================
% Conceptual groupings and collision risk
% ========================================================================
:- modeb(*,dcpa_unacceptable(+vessel,-vessel)).
:- modeb(*,dcpa_unacceptable(-vessel,+vessel)).
:- modeb(1,dcpa_unacceptable(+vessel,+vessel)).

:- modeb(*,dcpa_acceptable(+vessel,-vessel)).
:- modeb(*,dcpa_acceptable(-vessel,+vessel)).
:- modeb(1,dcpa_acceptable(+vessel,+vessel)).

:- modeb(*,tcpa_closing(+vessel,-vessel)).
:- modeb(*,tcpa_closing(-vessel,+vessel)).
:- modeb(1,tcpa_closing(+vessel,+vessel)).

:- modeb(*,actionable_range(+vessel,-vessel)).
:- modeb(*,actionable_range(-vessel,+vessel)).
:- modeb(1,actionable_range(+vessel,+vessel)).

:- modeb(*,ample_time(+vessel,-vessel)).
:- modeb(*,ample_time(-vessel,+vessel)).
:- modeb(1,ample_time(+vessel,+vessel)).

:- modeb(*,collision_risk(+vessel,-vessel)).
:- modeb(*,collision_risk(-vessel,+vessel)).
:- modeb(1,collision_risk(+vessel,+vessel)).

:- modeb(*,close_quarters_developing(+vessel,-vessel)).
:- modeb(*,close_quarters_developing(-vessel,+vessel)).
:- modeb(1,close_quarters_developing(+vessel,+vessel)).

:- modeb(*,close_quarters(+vessel,-vessel)).
:- modeb(*,close_quarters(-vessel,+vessel)).
:- modeb(1,close_quarters(+vessel,+vessel)).

:- modeb(*,rule2_extremis(+vessel,-vessel)).
:- modeb(*,rule2_extremis(-vessel,+vessel)).
:- modeb(1,rule2_extremis(+vessel,+vessel)).

% ========================================================================
% Encounter, conduct and duty (high-level background)
% ========================================================================
:- modeb(*,encounter(+vessel,-vessel,#encounter_type)).
:- modeb(*,encounter(-vessel,+vessel,#encounter_type)).
:- modeb(*,encounter(+vessel,+vessel,#encounter_type)).

:- modeb(*,encounter_and_conduct(+vessel,-vessel,#encounter_type,#conduct_type)).
:- modeb(*,encounter_and_conduct(-vessel,+vessel,#encounter_type,#conduct_type)).
:- modeb(*,encounter_and_conduct(+vessel,+vessel,#encounter_type,#conduct_type)).

:- modeb(*,duty(+vessel,-vessel,#duty_type)).
:- modeb(*,duty(-vessel,+vessel,#duty_type)).
:- modeb(*,duty(+vessel,+vessel,#duty_type)).

% ========================================================================
% Determinations: legal predicates in the learned rule body.
% ========================================================================
:- determination(take_action/1,sector/3).
:- determination(take_action/1,range/3).
:- determination(take_action/1,dcpa/3).
:- determination(take_action/1,tcpa/3).
:- determination(take_action/1,arc_overtaking/2).
:- determination(take_action/1,port_forward/2).
:- determination(take_action/1,port_aft/2).
:- determination(take_action/1,starboard_forward/2).
:- determination(take_action/1,starboard_aft/2).
:- determination(take_action/1,port/2).
:- determination(take_action/1,starboard/2).
:- determination(take_action/1,forward/2).
:- determination(take_action/1,aft/2).
:- determination(take_action/1,mutual_ahead/2).
:- determination(take_action/1,range_gt/3).
:- determination(take_action/1,range_ge/3).
:- determination(take_action/1,range_lt/3).
:- determination(take_action/1,range_le/3).
:- determination(take_action/1,dcpa_gt/3).
:- determination(take_action/1,dcpa_ge/3).
:- determination(take_action/1,dcpa_lt/3).
:- determination(take_action/1,dcpa_le/3).
:- determination(take_action/1,tcpa_gt/3).
:- determination(take_action/1,tcpa_ge/3).
:- determination(take_action/1,tcpa_lt/3).
:- determination(take_action/1,tcpa_le/3).
:- determination(take_action/1,dcpa_unacceptable/2).
:- determination(take_action/1,dcpa_acceptable/2).
:- determination(take_action/1,tcpa_closing/2).
:- determination(take_action/1,actionable_range/2).
:- determination(take_action/1,ample_time/2).
:- determination(take_action/1,collision_risk/2).
:- determination(take_action/1,close_quarters_developing/2).
:- determination(take_action/1,close_quarters/2).
:- determination(take_action/1,rule2_extremis/2).
:- determination(take_action/1,encounter/3).
:- determination(take_action/1,encounter_and_conduct/4).
:- determination(take_action/1,duty/3).




:- aleph_set(i,3).
:- aleph_set(clauselength,5).
:- aleph_set(minpos,1).
:- aleph_set(noise,0).

