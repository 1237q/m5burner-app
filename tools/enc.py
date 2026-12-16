#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""M5Burner 前端资源加解密：与 GuardAssets 完全一致的 AES-128-CBC/PKCS5

密钥派生：
  key = SHA256(签名指纹 + "|m5guard-v1")[:16]
  iv  = SHA256(签名指纹 + "|m5guard-iv-v1")[:16]
签名指纹 = 签名证书 DER 的 SHA-256，全小写十六进制（不带冒号）

用法：
  ./enc.py enc --sig <指纹> --in 明文 --out 密文
  ./enc.py dec --sig <指纹> --in 密文 --out 明文
"""
import argparse
import hashlib
import subprocess
import sys


def derive(sig: str, salt: str) -> str:
    return hashlib.sha256((sig + salt).encode("utf-8")).hexdigest()[:32]


def run(mode: str, sig: str, src: str, dst: str) -> None:
    sig = sig.strip().lower().replace(":", "")
    if len(sig) != 64:
        sys.exit("签名指纹应为 64 位十六进制")
    key = derive(sig, "|m5guard-v1")
    iv = derive(sig, "|m5guard-iv-v1")
    cmd = ["openssl", "enc", "-aes-128-cbc", "-K", key, "-iv", iv, "-in", src, "-out", dst]
    if mode == "dec":
        cmd.insert(2, "-d")
    subprocess.run(cmd, check=True)
    print("key=%s iv=%s -> %s" % (key, iv, dst))


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("mode", choices=["enc", "dec"])
    p.add_argument("--sig", required=True)
    p.add_argument("--in", dest="src", required=True)
    p.add_argument("--out", dest="dst", required=True)
    a = p.parse_args()
    run(a.mode, a.sig, a.src, a.dst)
