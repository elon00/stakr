import LeanVerify.Invariants
namespace LeanVerify
theorem stakr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakrMint st amt val = none := by
  simp [stakrMint, hLock]

theorem stakr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakrUnitCostWei) : stakrMint st amt val = none := by
  unfold stakrMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakr_zero_owner_rejected (st : ContractState) :
    stakrAcceptOwner st 0 = none := by
  simp [stakrAcceptOwner]
end LeanVerify
