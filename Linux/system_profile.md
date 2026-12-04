# System Profile — Aditya Devgan

**Course:** CSE103 · **Lab:** Capstone Q1 (CO1) · **Roll No.:** 2601060021
**Workstation:** `LAPTOP-CGOTMGF0` · **User:** `aditya_devgan`

This document records the hardware and operating-system details of the Linux workstation used for the CSE103 labs. The values were collected with `lscpu`, `free -h`, `lsblk`, `df -h` and `uname -a`.

## Workstation specifications

| Component | Specification |
|---|---|
| CPU model | AMD Ryzen 7 7445HS with Radeon 740M Graphics |
| CPU cores / threads | 8 physical cores · 16 logical processors |
| CPU clock speed | 3.2 GHz base clock |
| Total RAM | 7.4 GiB (≈ 8 GB) |
| Available RAM | 6.2 GiB free at capture (765 MiB in use) |
| Primary storage | 476 GiB (512 GB) NVMe SSD — 270 GiB used, 207 GiB free (57 %) |
| Operating system | Ubuntu Linux (WSL2 guest on Windows 11) |
| Kernel version | 6.18.54 |
| Architecture | x86_64 |
| Hostname | LAPTOP-CGOTMGF0 |
| Default shell | GNU Bash 5.x |

### How each value was obtained

```bash
lscpu | grep -E 'Model name|^CPU\(s\)|MHz'
free -h
lsblk -d -o NAME,SIZE,ROTA,MODEL      # ROTA=0 means SSD
df -h /
uname -a
```

* `lscpu` reports the CPU model, core/thread count and clock speed.
* `free -h` reports total, used and available memory in human-readable units.
* `lsblk -d -o NAME,SIZE,ROTA` lists block devices; `ROTA=0` identifies a solid-state drive.
* `df -h /` confirms the size and utilisation of the primary filesystem.
* `uname -a` prints the kernel name, release and architecture.

---

## Binary Number Representation

### 1. Decimal 75 → binary (repeated division by 2)

| Step | Division | Quotient | Remainder (bit) |
|---:|---|---:|---:|
| 1 | 75 ÷ 2 | 37 | **1** |
| 2 | 37 ÷ 2 | 18 | **1** |
| 3 | 18 ÷ 2 | 9 | **0** |
| 4 | 9 ÷ 2 | 4 | **1** |
| 5 | 4 ÷ 2 | 2 | **0** |
| 6 | 2 ÷ 2 | 1 | **0** |
| 7 | 1 ÷ 2 | 0 | **1** |

Reading the remainders from the **last step to the first** gives:

**75₁₀ = 1001011₂**

Verification: `64 + 8 + 2 + 1 = 75`. ✅

### 2. Binary 110101 → decimal (positional weights)

| Bit | Position | Weight (2ⁿ) | Value |
|---|--:|---:|---:|
| 1 | 5 | 32 | 32 |
| 1 | 4 | 16 | 16 |
| 0 | 3 | 8 | 0 |
| 1 | 2 | 4 | 4 |
| 0 | 1 | 2 | 0 |
| 1 | 0 | 1 | 1 |
| | | **Total** | **53** |

**110101₂ = 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀**

### 3. Why computers use binary internally

Computers use binary because digital circuits have two reliable, low-cost physical states — on and off — which map directly to the digits 1 and 0, making storage and logic operations fast and resistant to noise.
