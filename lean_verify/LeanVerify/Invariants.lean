import LeanVerify.Transitions
namespace LeanVerify
def drumSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= drumMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
