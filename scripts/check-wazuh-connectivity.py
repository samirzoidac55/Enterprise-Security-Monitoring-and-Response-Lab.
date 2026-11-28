"""Read-only TCP checks for Wazuh's default agent and enrollment endpoints."""
import argparse
import socket
import sys


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('manager', help='Wazuh manager IP address or hostname')
    parser.add_argument('--ports', type=int, nargs='+', default=[1514, 1515])
    parser.add_argument('--timeout', type=float, default=3.0)
    args = parser.parse_args()
    if args.timeout <= 0 or any(not 1 <= p <= 65535 for p in args.ports):
        parser.error('Use a positive timeout and ports between 1 and 65535.')
    failed = False
    for port in args.ports:
        try:
            with socket.create_connection((args.manager, port), timeout=args.timeout):
                print(f'OK   {args.manager}:{port} TCP reachable')
        except OSError as error:
            print(f'FAIL {args.manager}:{port} {error}')
            failed = True
    print('TCP reachability does not verify enrollment, authentication, or event delivery.')
    return 1 if failed else 0


if __name__ == '__main__':
    sys.exit(main())
