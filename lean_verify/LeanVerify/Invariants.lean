import LeanVerify.Transitions
namespace LeanVerify
def pangolin_scaled_shieldSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pangolin_scaled_shieldMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
