import LeanVerify.Transitions
namespace LeanVerify
def basexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= basexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
