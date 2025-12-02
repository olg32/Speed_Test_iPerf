
#!/usr/bin/env python3

import subprocess
import os

def clear_screen():
    # For Windows
    if os.name == 'nt':
        _ = os.system('cls')
    # For macOS and Linux
    else:
        _ = os.system('clear')

def run_iperf_client(server):
    subprocess.run(['iperf3','-c', server])

def main():
# List of server addresses to connect to
    servers = [
        '10.0.1.2',
        '10.0.2.2',
        '10.0.3.2',
        '10.0.4.2',
        '10.0.5.2',
        '10.0.6.2',
        '10.0.7.2',
    ]
    # Call the function to clear the screen
    clear_screen()

    for server in servers:
        print(f"TESTING {server}")
        run_iperf_client(server)
        input("Press Enter to continue.....")

if __name__ == '__main__':
    main()
