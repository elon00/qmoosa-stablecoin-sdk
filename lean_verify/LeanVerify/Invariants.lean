import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_stablecoin_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_stablecoin_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
