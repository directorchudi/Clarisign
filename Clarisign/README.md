# ClarisSign - Decentralized Identity Management

ClarisSign is a decentralized identity management smart contract built on the Stacks blockchain. It provides a secure, self-sovereign way for users to manage their digital identities without relying on centralized authorities.

##  Features

- **Self-Sovereign Identity**: Users maintain full control over their identity data
- **Decentralized Storage**: All identity information is stored on the blockchain
- **Profile Management**: Create and update display names, email addresses, and avatar images
- **Privacy-First**: Only the identity owner can update their information
- **Validation**: Built-in validation for display names and email addresses
- **Transparency**: Public read functions for identity verification

##  Architecture

ClarisSign uses Clarity smart contracts to store identity mappings between Stacks principals (wallet addresses) and user profile data including:

- Display Name (3-50 characters)
- Email Address (5-100 characters with @ and . validation)
- Avatar Image URL (optional, up to 256 characters)

##  Getting Started

### Prerequisites

- [Stacks CLI](https://docs.stacks.co/docs/write-smart-contracts/clarinet)
- [Clarinet](https://github.com/hirosystems/clarinet) for local development and testing

### Installation

1. Clone the repository:
```bash
git clone https://github.com/your-org/clarisign
cd clarisign
```

2. Install Clarinet (if not already installed):
```bash
curl -L https://github.com/hirosystems/clarinet/releases/download/v1.0.0/clarinet-linux-x64.tar.gz | tar xz
sudo mv clarinet /usr/local/bin
```

3. Initialize the project:
```bash
clarinet new clarisign
cd clarisign
```

##  Contract Functions

### Public Functions

#### `register-identity`
Register a new identity with display name and email address.

```clarity
(register-identity "john-doe" "john@example.com")
```

#### `update-identity-profile`
Update existing identity profile information.

```clarity
(update-identity-profile "john-smith" "johnsmith@example.com")
```

#### `set-avatar-image`
Set or update the avatar image URL for an identity.

```clarity
(set-avatar-image "https://example.com/avatar.jpg")
```

### Read-Only Functions

#### `get-identity-info`
Retrieve identity information for a given principal.

```clarity
(get-identity-info 'SP1234567890ABCDEF)
```

#### `get-identity-count`
Get the total number of registered identities.

```clarity
(get-identity-count)
```

#### `is-identity-registered`
Check if a principal has a registered identity.

```clarity
(is-identity-registered 'SP1234567890ABCDEF)
```

##  Validation Rules

- **Display Name**: Must be between 3-50 ASCII characters
- **Email Address**: Must be between 5-100 ASCII characters and contain both '@' and '.'
- **Avatar URL**: Must be a valid UTF-8 string up to 256 characters

##  Testing

Run the test suite using Clarinet:

```bash
clarinet test
```

Example test scenarios:
- Register new identity with valid data
- Attempt to register duplicate identity (should fail)
- Update existing identity profile
- Set and update avatar images
- Validate input constraints

##  Security Considerations

- **Identity Ownership**: Only the wallet owner can modify their identity
- **Input Validation**: All inputs are validated for length and format
- **Immutable History**: All changes are recorded on the blockchain
- **No Admin Functions**: The contract has no administrative backdoors

##  Deployment

### Testnet Deployment

```bash
clarinet deploy --testnet
```

### Mainnet Deployment

```bash
clarinet deploy --mainnet
```

##  Usage Examples

### JavaScript Integration

```javascript
import { StacksTestnet } from '@stacks/network';
import { contractPrincipalCV, stringAsciiCV } from '@stacks/transactions';

// Register identity
const registerTx = await makeContractCall({
  contractAddress: 'SP123...',
  contractName: 'clarisign',
  functionName: 'register-identity',
  functionArgs: [
    stringAsciiCV('alice'),
    stringAsciiCV('alice@example.com')
  ],
  // ... other transaction options
});


##  Contributing

We welcome contributions! Please see our [Contributing Guide](CONTRIBUTING.md) for details.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

##  License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

##  Support

- **Documentation**: [docs.clarisign.io](https://docs.clarisign.io)
- **Discord**: [Join our community](https://discord.gg/clarisign)
- **Issues**: [GitHub Issues](https://github.com/your-org/clarisign/issues)
- **Email**: support@clarisign.io

##  Acknowledgments

- Stacks Foundation for the blockchain infrastructure
- Clarity language development team
- Open source contributors and community

---

**Built with  for the decentralized web**