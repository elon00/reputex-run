import LeanVerify.Invariants
namespace LeanVerify
theorem reputex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reputex_runMint st amt val = none := by
  simp [reputex_runMint, hLock]

theorem reputex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reputex_runUnitCostWei) : reputex_runMint st amt val = none := by
  unfold reputex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem reputex_run_zero_owner_rejected (st : ContractState) :
    reputex_runAcceptOwner st 0 = none := by
  simp [reputex_runAcceptOwner]
end LeanVerify
