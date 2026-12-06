import LeanVerify.Invariants
namespace LeanVerify
theorem social_worker_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : social_worker_aiMint st amt val = none := by
  simp [social_worker_aiMint, hLock]

theorem social_worker_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * social_worker_aiUnitCostWei) : social_worker_aiMint st amt val = none := by
  unfold social_worker_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem social_worker_ai_zero_owner_rejected (st : ContractState) :
    social_worker_aiAcceptOwner st 0 = none := by
  simp [social_worker_aiAcceptOwner]
end LeanVerify
