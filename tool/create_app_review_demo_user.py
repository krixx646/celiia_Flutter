# -*- coding: utf-8 -*-
"""Create a disposable App Review demo account in Firebase Auth."""

from __future__ import annotations

import json
import secrets
import string
import sys
import urllib.error
import urllib.request

# Public client key from ios/Runner/GoogleService-Info.plist
API_KEY = "AIzaSyDImO5iOEuXB5ZS7KEfvvJPwcs0pv6CJW4"
IOS_BUNDLE_ID = "eu.thefit.celia"
EMAIL = "celiaboot750+celia.appreview.delete@gmail.com"
DISPLAY_NAME = "App Review Demo"


def post(path: str, body: dict) -> dict:
    url = f"https://identitytoolkit.googleapis.com/v1/{path}?key={API_KEY}"
    data = json.dumps(body).encode("utf-8")
    req = urllib.request.Request(
        url,
        data=data,
        headers={
            "Content-Type": "application/json",
            "X-Ios-Bundle-Identifier": IOS_BUNDLE_ID,
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def generate_password(length: int = 16) -> str:
    alphabet = string.ascii_letters + string.digits + "!@#$%"
    while True:
        pwd = "".join(secrets.choice(alphabet) for _ in range(length))
        if (
            any(c.islower() for c in pwd)
            and any(c.isupper() for c in pwd)
            and any(c.isdigit() for c in pwd)
        ):
            return pwd


def main() -> None:
    password = generate_password()
    try:
        created = post(
            "accounts:signUp",
            {
                "email": EMAIL,
                "password": password,
                "returnSecureToken": True,
            },
        )
    except urllib.error.HTTPError as err:
        body = err.read().decode("utf-8", errors="replace")
        if "EMAIL_EXISTS" in body:
            print("ACCOUNT_EXISTS")
            print(f"email={EMAIL}")
            print(
                "This demo account already exists. Reset its password in "
                "Firebase Console > Authentication if needed."
            )
            sys.exit(0)
        print(f"signup failed: {err.code} {body}", file=sys.stderr)
        sys.exit(1)

    id_token = created["idToken"]
    post(
        "accounts:update",
        {
            "idToken": id_token,
            "displayName": DISPLAY_NAME,
            "returnSecureToken": True,
        },
    )

    try:
        post(
            "accounts:sendOobCode",
            {
                "requestType": "VERIFY_EMAIL",
                "idToken": id_token,
            },
        )
        verification_sent = True
    except urllib.error.HTTPError:
        verification_sent = False

    print("CREATED")
    print(f"email={EMAIL}")
    print(f"password={password}")
    print(f"display_name={DISPLAY_NAME}")
    print(f"local_id={created.get('localId', '')}")
    print(f"verification_email_sent={verification_sent}")
    print()
    print("Before recording on iPhone:")
    print("1. Open the verification email in celiaboot750@gmail.com and confirm.")
    print("   (Or in Firebase Console > Authentication, mark email as verified.)")
    print("2. Sign in with the credentials above.")
    print("3. Profile tab > Delete Account > confirm > complete flow.")


if __name__ == "__main__":
    main()
