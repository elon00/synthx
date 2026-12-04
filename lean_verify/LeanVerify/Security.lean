import LeanVerify.Invariants
namespace LeanVerify
theorem synthx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synthxMint st amt val = none := by
  simp [synthxMint, hLock]

theorem synthx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synthxUnitCostWei) : synthxMint st amt val = none := by
  unfold synthxMint
  simp [Nat.not_le_of_lt hUnder]

theorem synthx_zero_owner_rejected (st : ContractState) :
    synthxAcceptOwner st 0 = none := by
  simp [synthxAcceptOwner]
end LeanVerify
