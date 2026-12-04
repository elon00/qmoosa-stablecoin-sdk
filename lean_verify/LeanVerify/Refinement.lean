import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_stablecoin_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_stablecoin_sdkMint qmoosa_stablecoin_sdkInit 2 (2 * qmoosa_stablecoin_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_stablecoin_sdkMint { qmoosa_stablecoin_sdkInit with locked := 2 } 1 qmoosa_stablecoin_sdkUnitCostWei = none := by decide
example : qmoosa_stablecoin_sdkAcceptOwner qmoosa_stablecoin_sdkInit 0 = none := by decide
end LeanVerify
