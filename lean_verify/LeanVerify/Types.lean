-- Grounded in pangolin-scaled-shield (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pangolin_scaled_shieldUnitCostWei : Nat := 100000
def pangolin_scaled_shieldMaxCap : Nat := 10000
def pangolin_scaled_shieldDecimals : Nat := 18
inductive PangolinScaledShieldErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
