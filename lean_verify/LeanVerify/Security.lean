import LeanVerify.Invariants
namespace LeanVerify
theorem omnix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omnixMint st amt val = none := by
  simp [omnixMint, hLock]

theorem omnix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omnixUnitCostWei) : omnixMint st amt val = none := by
  unfold omnixMint
  simp [Nat.not_le_of_lt hUnder]

theorem omnix_zero_owner_rejected (st : ContractState) :
    omnixAcceptOwner st 0 = none := by
  simp [omnixAcceptOwner]
end LeanVerify
