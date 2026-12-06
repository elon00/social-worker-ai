import LeanVerify.Correctness
namespace LeanVerify
def social_worker_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (social_worker_aiMint social_worker_aiInit 2 (2 * social_worker_aiUnitCostWei)).isSome = true := by decide
example : social_worker_aiMint { social_worker_aiInit with locked := 2 } 1 social_worker_aiUnitCostWei = none := by decide
example : social_worker_aiAcceptOwner social_worker_aiInit 0 = none := by decide
end LeanVerify
