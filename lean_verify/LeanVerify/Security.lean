import LeanVerify.Invariants
namespace LeanVerify
theorem puncher_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : puncher_runMint st amt val = none := by
  simp [puncher_runMint, hLock]

theorem puncher_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * puncher_runUnitCostWei) : puncher_runMint st amt val = none := by
  unfold puncher_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem puncher_run_zero_owner_rejected (st : ContractState) :
    puncher_runAcceptOwner st 0 = none := by
  simp [puncher_runAcceptOwner]
end LeanVerify
