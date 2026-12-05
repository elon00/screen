import LeanVerify.Transitions
namespace LeanVerify
def screenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= screenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
