import LeanVerify.Invariants
namespace LeanVerify
theorem flamegas_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flamegasMint st amt val = none := by
  simp [flamegasMint, hLock]

theorem flamegas_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flamegasUnitCostWei) : flamegasMint st amt val = none := by
  unfold flamegasMint
  simp [Nat.not_le_of_lt hUnder]

theorem flamegas_zero_owner_rejected (st : ContractState) :
    flamegasAcceptOwner st 0 = none := by
  simp [flamegasAcceptOwner]
end LeanVerify
