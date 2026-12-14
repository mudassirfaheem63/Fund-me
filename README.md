# 03 — Fund Me (Remix)

Contract ETH contributions leta hai, har address ki contribution record
karta hai, aur sirf owner withdraw kar sakta hai.

## Remix steps

1. Remix mein `FundMe.sol` banao, code paste karo, compiler `0.8.20`+
   se **Compile** karo.
2. **Deploy & Run**: Environment `Remix VM`, pehla account select rakho,
   **Deploy** dabao. Ye account **owner** hai. `owner` button se confirm karo.
3. **Contribution (owner account se):** Upar **Value** box mein `1`
   likho aur unit `Ether` select karo, phir deployed contract mein
   `fund` dabao. `getBalance` → `1000000000000000000` (1 ETH wei mein).
4. **Dusra contributor:** Account dropdown se dusra account select karo,
   Value `0.5` Ether karke `fund` dabao.
5. **Record check karo:** `contributions` mein pehla address dalo →
   `1000000000000000000`; dusra address → `500000000000000000`.
   `getContributorCount` → `2`. `getBalance` → `1500000000000000000`.
6. **Owner-only check:** Dusre account se `withdraw` dabao → transaction
   **revert** hogi (`NotOwner`). Yehi saboot hai ke sirf owner nikaal sakta hai.
7. **Withdraw:** Pehle (owner) account par wapas aao, Value `0` karo,
   `withdraw` dabao. `getBalance` → `0`, aur contributions bhi `0` ho jayengi.

## Assignment demand checklist

- [x] ETH contributions accept hoti hain (`fund`, payable)
- [x] Har address ki contribution record hoti hai (`contributions` mapping)
- [x] Sirf owner withdraw kar sakta hai (`onlyOwner`)

## Foundry + Sepolia

Ye project ab Foundry structure mein bhi hai (`src/`, `script/`, `test/`).
Upar walay Remix steps waisay hi hain, contract `src/FundMe.sol` mein hai.

```bash
forge test -vv
forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Deploy script sirf deploy nahi karti, assignment wala kaam bhi Sepolia
par kar deti hai, taake har step ka transaction hash mil jaye. Hashes
`broadcast/` folder ki `run-latest.json` mein hote hain. Saaray projects
ek saath chalane ke liye root mein `deploy-all-sepolia.sh` hai.
