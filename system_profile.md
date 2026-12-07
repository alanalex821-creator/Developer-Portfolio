# System Profile

## Hardware & OS Specifications

| Component | Specification |
|-----------|---------------|
| CPU Model Name | Intel(R) Xeon(R) Processor @ 2.30GHz |
| CPU Cores | 1 |
| Total RAM | 3.9Gi |
| Available RAM | 3.6Gi |
| Primary Storage | 256G - Virtual disk (VM); reports rotational flag, backing type not visible from inside the VM |
| Operating System | Ubuntu 24.04.5 LTS |
| Kernel Version | 6.18.44-fc-v1300 |

Commands used: `lscpu`, `free -h`, `lsblk`, `uname -a`

## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 / 2 | 37 | 1 |
| 2 | 37 / 2 | 18 | 1 |
| 3 | 18 / 2 | 9 | 0 |
| 4 | 9 / 2 | 4 | 1 |
| 5 | 4 / 2 | 2 | 0 |
| 6 | 2 / 2 | 1 | 0 |
| 7 | 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**

Check: 64 + 8 + 2 + 1 = 75

### Binary 110101 to Decimal (positional weight method)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

Sum: 32 + 16 + 0 + 4 + 0 + 1 = **53**, so **110101 (binary) = 53 (decimal)**

### Why binary?

Computers use binary because their electronic circuits have two reliable states (on/off, high/low voltage), which makes hardware simple, fast and noise-resistant.
