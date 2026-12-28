<div align = "center">
<img src="report/images/quantum.png" alt="logo" width="250"/>

![Tech1](https://img.shields.io/badge/Python-FE9B01?style=for-the-badge&logo=python&logoColor=77B5B6)&nbsp;
![Tech2](https://img.shields.io/badge/Docker-FE9B01?style=for-the-badge&logo=docker&logoColor=77B5B6)&nbsp;
![Tech3](https://img.shields.io/badge/OpenSSL-FE9B01?style=for-the-badge)&nbsp;
</div>

## Introduction
This repository contains all the material for our project on post-quantum cryptography in practice, carried out for the Quantum Computing course in the 2026/27 academic year at [**Politecnico di Torino**](https://www.polito.it/).

## Project scope
We study post-quantum cryptography from a theoretical point of view, then benchmark the NIST standards (ML-KEM, ML-DSA, SLH-DSA) against classical algorithms (RSA, ECDH, ECDSA). We compare key and signature sizes, speed and TLS 1.3 handshake overhead, including hybrid key exchange, with a focus on migration and crypto-agility.

## Project Environment Setup

**Prerequisites:** Git and Docker installed, with the Docker service running.
Run the commands from a Linux or WSL2 terminal.

1. Clone the repository and move to the project's main folder.

2. Build the image (only the first time, or when the `Dockerfile` changes):
   ```bash
   docker build -t pqc-bench .
   ```

3. Start the container:
   ```bash
   docker run -it --rm --cap-add=NET_ADMIN -v "$(pwd)":/work pqc-bench
   ```

4. Inside the container, run this smoke test to confirm that the environment
   was built correctly:
   ```bash
   ls
   openssl version
   openssl list -kem-algorithms | grep -i mlkem
   openssl list -signature-algorithms | grep -iE "ml-dsa|slh-dsa"
   python -c "import oqs; print(oqs.oqs_version(), oqs.oqs_python_version())"
   ```

**Expected results:**
- `ls` shows the project files and folders
- OpenSSL is version 3.5 or later
- ML-KEM, ML-DSA and SLH-DSA algorithms are listed
- The last command prints `0.16.0 0.16.0.2`
  (the `faulthandler is disabled` message is normal)

## Autori

- **Antonio Ceruso**        - *Project Manager & Developer*   - [Github](https://github.com/AntonioCherry)

- **Roberto Franza**          - *Project Manager & Developer*   - [Github](https://github.com/AntonioCherry)