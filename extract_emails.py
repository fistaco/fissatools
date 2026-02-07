#!/usr/bin/python3
import requests
import re
import sys


def harvest_emails(url):
    r = requests.get(url, verify=False)
    email_regex = re.compile(r"([-!#-'*+/-9=?A-Z^-~]+(\.[-!#-'*+/-9=?A-Z^-~]+)*|\"([]!#-[^-~ \t]|(\\[\t -~]))+\")@([-!#-'*+/-9=?A-Z^-~]+(\.[-!#-'*+/-9=?A-Z^-~]+)*|\[[\t -Z^-~]*])")

    emails = []
    regex_matches = [re.match(email_regex, word) for word in r.text.split(" ")]
    for match in regex_matches:
        if match is not None:
            emails.append(match.group(0))

    return emails

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Base usage: python3 extract_emails.py http://url")
        print("Multiple URLs: python3 extract_emails.py http://url_base/ page1 page2 ...")

    if len(sys.argv) == 2:
        urls = [sys.argv[1]]

    if len(sys.argv) > 2:
        url_base = sys.argv[1]
        if url_base[-1] != "/":
            url_base += "/"
        urls = [f"{url_base}{page}" for page in sys.argv[2:]]

    emails = []
    for url in urls:
        emails += harvest_emails(url)

    for email in emails:
        print(email)
