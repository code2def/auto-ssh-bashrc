# Auto-prepend ssh for AR* hosts with auto yes + pass
command_not_found_handle() {
    case "$1" in
        AG*|ag*|DAS*|10*)
            /usr/bin/expect -c '
                set timeout -1
                spawn ssh '"$1"'
                expect {
                    -re "yes/no" {
                        send "yes\r"
                        exp_continue
                    }
                    -re "Password:|password" {
                        send "<YOUR_PASSWORD>!\r"
                    }
                }
                interact
            '
            ;;
       
#Auto for accedians

        *-AT-*|*-at-*|*-OP-*|*-op-*)
            /usr/bin/expect -c '
                set timeout -1
                set host "lo0-'$(echo $1 | tr A-Z a-z)'.etherline.<EXAMPLE.COM>"
                spawn ssh $host
                expect {
                    -re "yes/no" {
                        send "yes\r"
                        exp_continue
                    }
                    -re "password.*:" {
                        send "<YOUR_PASSWORD>!\r"
                    }
                }
                interact
            '
            ;;
        *_CT_*|*_ct_*)
            /usr/bin/expect -c '
                set timeout -1
                set host "'$(echo $1 | tr A-Z a-z)'.lanlink.<EXAMPLE.COM>"
                spawn ssh $host
                expect {
                    -re "yes/no" {
                        send "yes\r"
                        exp_continue
                    }
                    -re "password.*:" {
                        send "<YOUR_PASSWORD>!\r"
                    }
                }
                interact
            '
            ;;
        *)
            echo "$1: command not found"
            ;;
    esac
}
