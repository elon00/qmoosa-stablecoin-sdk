import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_stablecoin_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_stablecoin_sdkMint st amt val = none := by
  simp [qmoosa_stablecoin_sdkMint, hLock]

theorem qmoosa_stablecoin_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_stablecoin_sdkUnitCostWei) : qmoosa_stablecoin_sdkMint st amt val = none := by
  unfold qmoosa_stablecoin_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_stablecoin_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_stablecoin_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_stablecoin_sdkAcceptOwner]
end LeanVerify
