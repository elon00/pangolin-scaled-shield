import LeanVerify.Correctness
namespace LeanVerify
def pangolin_scaled_shieldInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pangolin_scaled_shieldMint pangolin_scaled_shieldInit 2 (2 * pangolin_scaled_shieldUnitCostWei)).isSome = true := by decide
example : pangolin_scaled_shieldMint { pangolin_scaled_shieldInit with locked := 2 } 1 pangolin_scaled_shieldUnitCostWei = none := by decide
example : pangolin_scaled_shieldAcceptOwner pangolin_scaled_shieldInit 0 = none := by decide
end LeanVerify
