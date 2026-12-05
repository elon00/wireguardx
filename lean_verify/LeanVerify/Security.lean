import LeanVerify.Invariants
namespace LeanVerify
theorem wireguardx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wireguardxMint st amt val = none := by
  simp [wireguardxMint, hLock]

theorem wireguardx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wireguardxUnitCostWei) : wireguardxMint st amt val = none := by
  unfold wireguardxMint
  simp [Nat.not_le_of_lt hUnder]

theorem wireguardx_zero_owner_rejected (st : ContractState) :
    wireguardxAcceptOwner st 0 = none := by
  simp [wireguardxAcceptOwner]
end LeanVerify
