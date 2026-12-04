import LeanVerify.Transitions
namespace LeanVerify
def omnixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omnixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
