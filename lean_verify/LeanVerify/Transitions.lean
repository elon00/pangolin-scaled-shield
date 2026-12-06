import LeanVerify.State
namespace LeanVerify
def pangolin_scaled_shieldMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * pangolin_scaled_shieldUnitCostWei then none
  else if st.totalSupply + amount > pangolin_scaled_shieldMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def pangolin_scaled_shieldAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
