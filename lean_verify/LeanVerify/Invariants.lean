import LeanVerify.Transitions
namespace LeanVerify
def flamegasSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flamegasMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
