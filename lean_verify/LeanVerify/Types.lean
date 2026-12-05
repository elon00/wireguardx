-- Grounded in wireguardx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wireguardxUnitCostWei : Nat := 100000
def wireguardxMaxCap : Nat := 10000
def wireguardxDecimals : Nat := 18
inductive WireguardxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
