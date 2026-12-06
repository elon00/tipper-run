import LeanVerify.Invariants
namespace LeanVerify
theorem tipper_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tipper_runMint st amt val = none := by
  simp [tipper_runMint, hLock]

theorem tipper_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tipper_runUnitCostWei) : tipper_runMint st amt val = none := by
  unfold tipper_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem tipper_run_zero_owner_rejected (st : ContractState) :
    tipper_runAcceptOwner st 0 = none := by
  simp [tipper_runAcceptOwner]
end LeanVerify
