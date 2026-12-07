import LeanVerify.Invariants
namespace LeanVerify
theorem pangolin_scaled_shield_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pangolin_scaled_shieldMint st amt val = none := by
  simp [pangolin_scaled_shieldMint, hLock]

theorem pangolin_scaled_shield_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pangolin_scaled_shieldUnitCostWei) : pangolin_scaled_shieldMint st amt val = none := by
  unfold pangolin_scaled_shieldMint
  simp [Nat.not_le_of_lt hUnder]

theorem pangolin_scaled_shield_zero_owner_rejected (st : ContractState) :
    pangolin_scaled_shieldAcceptOwner st 0 = none := by
  simp [pangolin_scaled_shieldAcceptOwner]
end LeanVerify
