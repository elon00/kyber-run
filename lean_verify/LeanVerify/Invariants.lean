import LeanVerify.Transitions
namespace LeanVerify
def kyber_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kyber_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
