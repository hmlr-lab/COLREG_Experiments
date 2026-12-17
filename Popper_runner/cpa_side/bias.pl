head_pred(cpa_side,3).
type(cpa_side,(agent,vessel,side_value)).
max_vars(5).
max_body(4).


body_pred(encounter,3).
body_pred(mutual_ahead,2).
body_pred(encounter_and_conduct,4).
body_pred(duty,3).
body_pred(rule2_extremis,2).


body_pred(sector,3).
body_pred(range,3).
body_pred(dcpa,3).
body_pred(tcpa,3).
body_pred(arc_overtaking,2).


body_pred(port_forward,2).
body_pred(port_aft,2).
body_pred(starboard_forward,2).
body_pred(starboard_aft,2).
body_pred(port,2).
body_pred(starboard,2).
body_pred(forward,2).
body_pred(aft,2).
body_pred(port_beam,2).
body_pred(starboard_beam,2).
body_pred(ahead,2).
body_pred(astern,2).


body_pred(collision_risk,2).
body_pred(close_quarters_developing,2).
body_pred(close_quarters,2).

body_pred(dcpa_unacceptable,2).
body_pred(dcpa_acceptable,2).
body_pred(tcpa_closing,2).
body_pred(actionable_range,2).
body_pred(ample_time,2).

body_pred(less_and_adjacent,2).
body_pred(less_than,2).
body_pred(greater_than,2).
body_pred(less_or_equal,2).
body_pred(greater_or_equal,2).


body_pred(range_gt,3).
body_pred(range_ge,3).
body_pred(range_lt,3).
body_pred(range_le,3).


body_pred(dcpa_gt,3).
body_pred(dcpa_ge,3).
body_pred(dcpa_lt,3).
body_pred(dcpa_le,3).


body_pred(tcpa_gt,3).
body_pred(tcpa_ge,3).
body_pred(tcpa_lt,3).
body_pred(tcpa_le,3).




type(sector,(agent,vessel,sector_value)).
% type(range,(agent,vessel,range_value)).
% type(dcpa,(agent,vessel,dcpa_value)).
% type(tcpa,(agent,vessel,tcpa_value)).
type(arc_overtaking,(agent,vessel)).

type(port_forward,(agent,vessel)).
type(port_aft,(agent,vessel)).
type(starboard_forward,(agent,vessel)).
type(starboard_aft,(agent,vessel)).
type(port,(agent,vessel)).
type(starboard,(agent,vessel)).
type(forward,(agent,vessel)).
type(aft,(agent,vessel)).
type(port_beam, (agent, vessel)).
type(starboard_beam, (agent, vessel)).
type(astern, (agent, vessel)).
type(ahead, (agent, vessel)).

type(range,(agent,vessel,order_value)).
type(dcpa,(agent,vessel,order_value)).
type(tcpa,(agent,vessel,order_value)).

type(less_and_adjacent,(order_value,order_value)).
type(less_than,(order_value,order_value)).
type(greater_than,(order_value,order_value)).
type(less_or_equal,(order_value,order_value)).
type(greater_or_equal,(order_value,order_value)).

type(range_gt,(agent,vessel,order_value)).
type(range_ge,(agent,vessel,order_value)).
type(range_lt,(agent,vessel,order_value)).
type(range_le,(agent,vessel,order_value)).

type(dcpa_gt,(agent,vessel,order_value)).
type(dcpa_ge,(agent,vessel,order_value)).
type(dcpa_lt,(agent,vessel,order_value)).
type(dcpa_le,(agent,vessel,order_value)).

type(tcpa_gt,(agent,vessel,order_value)).
type(tcpa_ge,(agent,vessel,order_value)).
type(tcpa_lt,(agent,vessel,order_value)).
type(tcpa_le,(agent,vessel,order_value)).

type(dcpa_unacceptable,(agent,vessel)).
type(dcpa_acceptable,(agent,vessel)).
type(tcpa_closing,(agent,vessel)).
type(actionable_range,(agent,vessel)).
type(ample_time,(agent,vessel)).

type(collision_risk,(agent,vessel)).
type(close_quarters_developing,(agent,vessel)).
type(close_quarters,(agent,vessel)).
type(encounter,(agent,vessel,encounter_rule)).
type(mutual_ahead,(agent,vessel)).
type(encounter_and_conduct,(agent,vessel,encounter_rule,conduct_rule)).
type(duty,(agent,vessel,duty_rule)).
type(rule2_extremis,(agent,vessel)).


magic_value_type(duty_rule).
magic_value_type(encounter_rule).
magic_value_type(conduct_rule).

magic_value_type(sector_value).
% magic_value_type(range_value).
% magic_value_type(dcpa_value).
% magic_value_type(tcpa_value).
magic_value_type(order_value).
magic_value_type(side_value).