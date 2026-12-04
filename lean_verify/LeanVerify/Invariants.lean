import LeanVerify.Transitions
namespace LeanVerify
def autofxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= autofxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
