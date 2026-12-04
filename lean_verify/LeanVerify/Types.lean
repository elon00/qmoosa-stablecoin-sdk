-- Grounded in qmoosa-stablecoin-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_stablecoin_sdkUnitCostWei : Nat := 100000
def qmoosa_stablecoin_sdkMaxCap : Nat := 10000
def qmoosa_stablecoin_sdkDecimals : Nat := 18
inductive QmoosaStablecoinSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
