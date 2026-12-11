Create unique name for session and pass as environment variable to scroll

exec <update dbus> <scopify self with graphical-session.target etc>

instead of "swaymsg exit" run "systemctl --user stop <scope>" which should stop child units, the target and finally sway




pseudo


### pseudo simple
Very easy, but not very polished

Pros:
- Easy
- Works (kinda)

Cons:
- If started with sytemd-run, it breaks external management
- Programs started with `exec` run before scope comes online

#### startup
if root-session then
    export START_TARGET=1
fi

export WM_PID=$$

exec wm

#### config
exec
    load-dbus-user-environment
    properties = ....
    if START_TARGET then properties += PartOfEtc graphical-session.target fi
    scopify WM_PID <scope-name>

shutdown
    systemctl stop <scope-name>



### pseudo full

#### startup
