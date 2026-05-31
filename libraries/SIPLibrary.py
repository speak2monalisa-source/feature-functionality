import subprocess
import os

class SIPLibrary:

    def run_sipp(self,
                 remote_ip,
                 scenario,
                 users_file="",
                 rate="1",
                 calls="1"):

        cmd = [
            "sipp",
            remote_ip,
            "-sf", scenario,
            "-r", str(rate),
            "-m", str(calls)
        ]

        if users_file:
            cmd.extend(["-inf", users_file])

        result = subprocess.run(
            cmd,
            capture_output=True,
            text=True
        )

        return result.stdout

    def execute_command(self, command):

        result = subprocess.run(
            command,
            shell=True,
            capture_output=True,
            text=True
        )

        return result.stdout