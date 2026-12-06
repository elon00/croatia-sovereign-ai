import LeanVerify.Invariants
namespace LeanVerify
theorem croatia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : croatia_sovereign_aiExecute st n c sig = none := by
  simp [croatia_sovereign_aiExecute, hP]

theorem croatia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    croatia_sovereign_aiExecute st n c false = none := by
  simp [croatia_sovereign_aiExecute]

theorem croatia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : croatia_sovereign_aiExecute st n c sig = none := by
  unfold croatia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
