import LeanVerify.Transitions
namespace LeanVerify
def genuxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genuxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
