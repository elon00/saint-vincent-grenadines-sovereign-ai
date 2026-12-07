import LeanVerify.Invariants
namespace LeanVerify
theorem saint_vincent_grenadines_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : saint_vincent_grenadines_sovereign_aiExecute st n c sig = none := by
  simp [saint_vincent_grenadines_sovereign_aiExecute, hP]

theorem saint_vincent_grenadines_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    saint_vincent_grenadines_sovereign_aiExecute st n c false = none := by
  simp [saint_vincent_grenadines_sovereign_aiExecute]

theorem saint_vincent_grenadines_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : saint_vincent_grenadines_sovereign_aiExecute st n c sig = none := by
  unfold saint_vincent_grenadines_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
