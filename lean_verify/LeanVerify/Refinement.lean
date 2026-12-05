import LeanVerify.Correctness
namespace LeanVerify
def wireguardxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wireguardxMint wireguardxInit 2 (2 * wireguardxUnitCostWei)).isSome = true := by decide
example : wireguardxMint { wireguardxInit with locked := 2 } 1 wireguardxUnitCostWei = none := by decide
example : wireguardxAcceptOwner wireguardxInit 0 = none := by decide
end LeanVerify
