import LeanVerify.Transitions
namespace LeanVerify
def decryptxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= decryptxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
