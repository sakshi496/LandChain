// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title  LandChain Registry
 * @notice Tamper-proof land ownership registry — Ethereum Sepolia testnet
 *
 * ── DEPLOY IN 5 MINUTES ────────────────────────────────────────────────────
 *  1. Open https://remix.ethereum.org
 *  2. New file → paste this entire code
 *  3. Compiler tab → version 0.8.19 → click "Compile LandRegistry.sol"
 *  4. Deploy tab → Environment: "Injected Provider - MetaMask"
 *  5. Switch MetaMask to "Sepolia" testnet
 *  6. Click Deploy → confirm in MetaMask popup
 *  7. Copy the deployed address → paste into index.html (CONTRACT_ADDRESS)
 *
 * ── FREE SEPOLIA ETH (gas money) ───────────────────────────────────────────
 *  → https://sepoliafaucet.com
 *  → https://faucet.quicknode.com/ethereum/sepolia
 */
contract LandRegistry {

    // ── Structs ───────────────────────────────────────────────────────────────

    struct Land {
        string  landId;
        address owner;
        string  ownerName;
        string  location;
        uint256 area;
        uint256 registeredAt;
        bool    exists;
    }

    struct TransferRecord {
        address from;
        string  fromName;
        address to;
        string  toName;
        uint256 timestamp;
    }

    struct FraudLog {
        string  landId;
        address attacker;
        string  attackerName;
        string  reason;
        uint256 timestamp;
    }

    // ── State ─────────────────────────────────────────────────────────────────

    address public immutable admin;

    mapping(string => Land)             public  lands;
    mapping(string => TransferRecord[]) private transferHistory;
    FraudLog[]                          private fraudLogs;

    uint256 public totalLands;
    uint256 public totalTransfers;
    uint256 public totalFraud;

    // ── Events ────────────────────────────────────────────────────────────────

    event LandRegistered(
        string  indexed landId,
        address indexed owner,
        string          ownerName,
        string          location,
        uint256         area,
        uint256         timestamp
    );

    event OwnershipTransferred(
        string  indexed landId,
        address indexed from,
        string          fromName,
        address indexed to,
        string          toName,
        uint256         timestamp
    );

    event FraudAttempted(
        string  indexed landId,
        address indexed attacker,
        string          attackerName,
        string          reason,
        uint256         timestamp
    );

    // ── Constructor ───────────────────────────────────────────────────────────

    constructor() {
        admin = msg.sender;
    }

    // ── Write Functions ───────────────────────────────────────────────────────

    /**
     * @notice Register a new land parcel. landId must be globally unique.
     */
    function registerLand(
        string memory landId,
        string memory ownerName,
        string memory location,
        uint256       area
    ) external {
        require(bytes(landId).length   > 0, "Land ID cannot be empty");
        require(bytes(location).length > 0, "Location cannot be empty");
        require(area > 0,                   "Area must be > 0");

        if (lands[landId].exists) {
            _logFraud(landId, msg.sender, ownerName, "Duplicate registration attempt");
            revert("FRAUD BLOCKED: Land already registered");
        }

        lands[landId] = Land({
            landId:       landId,
            owner:        msg.sender,
            ownerName:    ownerName,
            location:     location,
            area:         area,
            registeredAt: block.timestamp,
            exists:       true
        });

        transferHistory[landId].push(TransferRecord({
            from:      address(0),
            fromName:  "GENESIS",
            to:        msg.sender,
            toName:    ownerName,
            timestamp: block.timestamp
        }));

        totalLands++;
        emit LandRegistered(landId, msg.sender, ownerName, location, area, block.timestamp);
    }

    /**
     * @notice Transfer ownership. Only the current owner can call this.
     */
    function transferOwnership(
        string  memory landId,
        address        newOwner,
        string  memory newOwnerName
    ) external {
        require(lands[landId].exists,   "Land ID not found");
        require(newOwner != address(0), "Invalid new owner");
        require(newOwner != msg.sender, "Cannot transfer to yourself");

        if (lands[landId].owner != msg.sender) {
            _logFraud(landId, msg.sender, "Unknown", "Transfer attempted by non-owner");
            revert("FRAUD BLOCKED: You are not the owner");
        }

        address prevOwner  = lands[landId].owner;
        string memory prevName = lands[landId].ownerName;

        lands[landId].owner     = newOwner;
        lands[landId].ownerName = newOwnerName;

        transferHistory[landId].push(TransferRecord({
            from:      prevOwner,
            fromName:  prevName,
            to:        newOwner,
            toName:    newOwnerName,
            timestamp: block.timestamp
        }));

        totalTransfers++;
        emit OwnershipTransferred(landId, prevOwner, prevName, newOwner, newOwnerName, block.timestamp);
    }

    // ── Read Functions (free — no gas) ────────────────────────────────────────

    function getLand(string memory landId)
        external view
        returns (string memory, address, string memory, string memory, uint256, uint256)
    {
        require(lands[landId].exists, "Land not found");
        Land memory l = lands[landId];
        return (l.landId, l.owner, l.ownerName, l.location, l.area, l.registeredAt);
    }

    function getHistory(string memory landId)
        external view returns (TransferRecord[] memory)
    {
        require(lands[landId].exists, "Land not found");
        return transferHistory[landId];
    }

    function getFraudLogs()
        external view returns (FraudLog[] memory)
    {
        return fraudLogs;
    }

    function getStats()
        external view returns (uint256, uint256, uint256)
    {
        return (totalLands, totalTransfers, totalFraud);
    }

    function landExists(string memory landId)
        external view returns (bool)
    {
        return lands[landId].exists;
    }

    // ── Internal ──────────────────────────────────────────────────────────────

    function _logFraud(
        string memory landId,
        address attacker,
        string memory attackerName,
        string memory reason
    ) internal {
        fraudLogs.push(FraudLog({
            landId:       landId,
            attacker:     attacker,
            attackerName: attackerName,
            reason:       reason,
            timestamp:    block.timestamp
        }));
        totalFraud++;
        emit FraudAttempted(landId, attacker, attackerName, reason, block.timestamp);
    }
}
