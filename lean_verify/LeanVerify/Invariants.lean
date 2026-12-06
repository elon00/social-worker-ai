import LeanVerify.Transitions
namespace LeanVerify
def social_worker_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= social_worker_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
