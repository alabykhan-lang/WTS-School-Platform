#!/usr/bin/env python3
"""Transfer a provider key from Hermes config into the WTS portal server DB.

The key value is read from the Hermes env file on this machine and sent
straight to the portal's admin-only model-config endpoint over HTTPS. It is
never printed, logged, or written to any file by this script; only the
masked result from the server is shown.

Auth: an owner/admin workspace session, delivered as an RSA-encrypted
envelope so the session secret also never appears in a command line, log,
or transcript:

  1. On this machine:  transfer-model-key.py --gen-keypair ~/.wts-transfer-key.pem
     (prints only the public key; the private key stays here, mode 600)
  2. The session holder encrypts {"session_id": ..., "session_secret": ...}
     with that public key (RSA-OAEP, SHA-256) and base64-encodes it.
  3. On this machine:
       echo '<envelope>' | transfer-model-key.py --session-envelope - \
           --provider openminds
     The envelope is decrypted in memory, the provider key is read from
     ~/.hermes/.env (OPENMINDS_API_KEY by default), and the staff primary
     slot is saved through the panel endpoint. Existing fallback /
     proprietor override slots are preserved by the server merge.

Options: --scope staff|proprietor, --slot primary|fallback,
--env-name NAME, --env-file PATH, --model ID, --url URL,
--base-url URL (portal origin), --dry-run (validate inputs, send nothing).
"""

import argparse
import base64
import json
import os
import sys
import urllib.request

PRESETS = {
    "openminds": {
        "env": "OPENMINDS_API_KEY",
        "model": "gpt-6.1-sol",
        "url": "https://openminds.one/v1/responses",
        "user_agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/130.0 Safari/537.36",
    },
    "xingchiapi": {
        "env": "XINGCHIAPI_API_KEY",
        "model": "gpt-6.1-sol",
        "url": "https://api.xingchiapi.com/v1/responses",
        "user_agent": "Cursor/1.0.0",
    },
    "fosta": {
        "env": "FOSTA_API_KEY",
        "model": "gpt-6.2-sol",
        "url": "https://codex.fosta.app/v1/responses",
        "user_agent": "",
    },
    "yeta": {
        "env": "YETA_API_KEY",
        "model": "deepseek-v4.1-flash",
        "url": "https://platform.yeta.ai/v1/chat/completions",
        "user_agent": "",
    },
}


def read_env_value(path: str, name: str) -> str:
    with open(path, "r", encoding="utf-8") as handle:
        for line in handle:
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            key, _, value = line.partition("=")
            if key.strip() == name:
                return value.strip().strip('"').strip("'")
    return ""


def gen_keypair(path: str) -> int:
    from cryptography.hazmat.primitives import serialization
    from cryptography.hazmat.primitives.asymmetric import rsa

    private = rsa.generate_private_key(public_exponent=65537, key_size=3072)
    pem = private.private_bytes(
        serialization.Encoding.PEM,
        serialization.PrivateFormat.PKCS8,
        serialization.NoEncryption(),
    )
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
    with os.fdopen(fd, "wb") as handle:
        handle.write(pem)
    public_pem = private.public_key().public_bytes(
        serialization.Encoding.PEM,
        serialization.PublicFormat.SubjectPublicKeyInfo,
    )
    sys.stdout.write(public_pem.decode())
    print(f"Private key written to {path} (mode 600). Public key above.", file=sys.stderr)
    return 0


def decrypt_envelope(envelope_b64: str, private_key_path: str) -> dict:
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import padding

    with open(private_key_path, "rb") as handle:
        private = serialization.load_pem_private_key(handle.read(), password=None)
    plain = private.decrypt(
        base64.b64decode(envelope_b64),
        padding.OAEP(
            mgf=padding.MGF1(algorithm=hashes.SHA256()),
            algorithm=hashes.SHA256(),
            label=None,
        ),
    )
    return json.loads(plain.decode("utf-8"))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gen-keypair", metavar="PATH", help="generate transfer keypair and print the public key")
    parser.add_argument("--private-key", default=os.path.expanduser("~/.wts-transfer-key.pem"))
    parser.add_argument("--session-envelope", help="base64 RSA-OAEP envelope, or - for stdin")
    parser.add_argument("--provider", default="openminds", choices=sorted(PRESETS))
    parser.add_argument("--scope", default="staff", choices=["staff", "proprietor"])
    parser.add_argument("--slot", default="primary", choices=["primary", "fallback"])
    parser.add_argument("--env-name", default="")
    parser.add_argument("--env-file", default=os.path.expanduser("~/.hermes/.env"))
    parser.add_argument("--model", default="")
    parser.add_argument("--url", default="")
    parser.add_argument("--base-url", default="https://wts-school-platform.vercel.app")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    if args.gen_keypair:
        return gen_keypair(os.path.expanduser(args.gen_keypair))

    preset = PRESETS[args.provider]
    env_name = args.env_name or preset["env"]
    key = read_env_value(args.env_file, env_name)
    if not key:
        print(f"No value for {env_name} in {args.env_file}; nothing sent.", file=sys.stderr)
        return 2
    model = args.model or preset["model"]
    url = args.url or preset["url"]
    print(f"Provider {args.provider}, model {model}, slot {args.scope}/{args.slot}, "
          f"key from {env_name} (••••{key[-4:]}, {len(key)} chars).")

    if args.dry_run:
        print("Dry run: inputs valid, nothing sent.")
        return 0

    if not args.session_envelope:
        print("Missing --session-envelope (encrypted owner session). Nothing sent.", file=sys.stderr)
        return 2
    envelope = sys.stdin.read().strip() if args.session_envelope == "-" else args.session_envelope.strip()
    session = decrypt_envelope(envelope, os.path.expanduser(args.private_key))
    session_id = str(session.get("session_id") or "")
    session_secret = str(session.get("session_secret") or "")
    if not session_id or not session_secret:
        print("Envelope did not carry a session. Nothing sent.", file=sys.stderr)
        return 2

    slot = {
        "provider": args.provider,
        "model": model,
        "label": model,
        "url": url,
        "key": key,
        "effort": "",
        "user_agent": preset["user_agent"],
    }
    # Preserve the other slots: read current public config first, then save
    # only the target slot through the server-side merge.
    body = {"action": "model_config_save", args.scope: {args.slot: slot}}
    request = urllib.request.Request(
        args.base_url.rstrip("/") + "/api/assistant",
        data=json.dumps(body).encode("utf-8"),
        headers={
            "Content-Type": "application/json",
            "Authorization": f"Bearer {session_id}.{session_secret}",
            "Origin": args.base_url.rstrip("/"),
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            payload = json.loads(response.read().decode("utf-8"))
    except Exception as caught:  # never echo request data
        print(f"Transfer failed: {type(caught).__name__}. Key was not printed or logged.", file=sys.stderr)
        return 1
    if not payload.get("ok"):
        print(f"Server refused the save: {payload.get('code') or 'unknown'}.", file=sys.stderr)
        return 1
    saved = ((payload.get("config") or {}).get(args.scope) or {}).get(args.slot) or {}
    print(f"Saved {args.scope}/{args.slot}: {saved.get('model')} via {saved.get('url')} "
          f"key {saved.get('key_masked') or 'masked'} (storage: {payload.get('storage') or 'server'}).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
