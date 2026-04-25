#include <iostream>
#include <cstdlib>
#include <string>

using namespace std;

string BASE = getenv("HOME") + string("/LyduOSbeta/apps/");

void boot() {
    cout << "LyduOS booting...\n";
    system("sleep 1");

    cout << "Initializing kernel...\n";
    system("sleep 1");

    cout << "Starting services...\n";
    system("sleep 1");

    cout << "Loading applications...\n";
    system("sleep 1");

    cout << "\nWelcome Dev\n";
    cout << "LyduOS 1.0 (jackalope)\n\n";
}

void help() {
    cout << "\nAvailable commands:\n";
    cout << "run <app>\n";
    cout << "help\n";
    cout << "switch-bash\n";
    cout << "shutdown\n\n";

    cout << "Apps:\n";
    cout << "mylydu\n";
    cout << "lydumusic\n";
    cout << "lyduoffice\n";
    cout << "lyducalc\n";
    cout << "lydunavigator\n";
    cout << "lydumanager\n";
    cout << "lydustore\n";
    cout << "lyduget\n";
    cout << "lyduchat\n";
    cout << "lydumail\n";
    cout << "lypoint\n\n";
}

void run_app(string app) {
    string cmd = "bash " + BASE + app + "/main.sh";

    int result = system(cmd.c_str());

    if (result != 0) {
        cout << "App not found or failed: " << app << endl;
    }
}

int main() {

    boot();

    string input;

    while (true) {
        cout << "LyduOS> ";
        getline(cin, input);

        if (input == "help") {
            help();
        }

        else if (input.rfind("run ", 0) == 0) {
            string app = input.substr(4);
            run_app(app);
        }

        else if (input == "switch-bash") {
            cout << "Switching to Bash...\n";
            system("bash");
        }

        else if (input == "shutdown") {
            cout << "\nSaving session...\n";
            system("sleep 1");

            cout << "Stopping services...\n";
            system("sleep 1");

            cout << "LyduOS stopped.\n";
            cout << "Goodbye Dev\n";
            break;
        }

        else {
            cout << "Command not found. Use 'help'\n";
        }
    }

    return 0;
}
