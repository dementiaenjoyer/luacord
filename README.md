# luacord
a utility which allows you to write themes and user scripts for discord's electron app using lua w/ fengari!

# instructions
install julia (https://julialang.org/)
install the "JuliaC" package

run build.jl by cding the dir & doing "julia build.jl"

wait for it to install any missing packages

wait for luacord to be compiled

executable + libraries will be output into build/bin (same with the "utilities" and "plugins" folder if the 'CLONE_DEPENDENCIES' constant is set to true).

note: this file will be approximately 200-300MB big because it's not just the project's code being compiled, it's also the language itself + the HTTP & JSON packages. if you want to avoid needing to turn it into an executable, you can just uncomment the two lines at the bottom of "luacord.jl", and run it using "julia main/src/luacord.jl".
# optional
if you want luacord to automatically launch with discord, find where your shortcut is located
right click -> properties -> change the "Target" field into the path to the luacord executable,
then change the "Start In" field into the same directory as the executable is inside of.

(or make a new shortcut for luacord.)

# examples
there is currently one example located inside of the "plugins" folder showcasing a simple notification.

# scripts
the environment for luacord is very small - it's primarily reliant on fengari, so look up the documentation for that.
