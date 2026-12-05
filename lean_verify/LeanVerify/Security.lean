import LeanVerify.Invariants
namespace LeanVerify
theorem celest_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : celest_runMint st amt val = none := by
  simp [celest_runMint, hLock]

theorem celest_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * celest_runUnitCostWei) : celest_runMint st amt val = none := by
  unfold celest_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem celest_run_zero_owner_rejected (st : ContractState) :
    celest_runAcceptOwner st 0 = none := by
  simp [celest_runAcceptOwner]
end LeanVerify
