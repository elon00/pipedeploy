import LeanVerify.Transitions
namespace LeanVerify
def pipedeploySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pipedeployMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
