import LeanVerify.Invariants
namespace LeanVerify
theorem decryptx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : decryptxMint st amt val = none := by
  simp [decryptxMint, hLock]

theorem decryptx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * decryptxUnitCostWei) : decryptxMint st amt val = none := by
  unfold decryptxMint
  simp [Nat.not_le_of_lt hUnder]

theorem decryptx_zero_owner_rejected (st : ContractState) :
    decryptxAcceptOwner st 0 = none := by
  simp [decryptxAcceptOwner]
end LeanVerify
