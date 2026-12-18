fish_vi_key_bindings
set -g theme_color_scheme dracula

set -e fish_user_paths
set -U fish_user_paths $HOME/.local/bin $fish_user_paths

# *env
set -U fish_user_paths $HOME/.pyenv/bin $fish_user_paths
set -U fish_user_paths $HOME/.rbenv/bin $fish_user_paths
set -U fish_user_paths $HOME/.jenv/bin $fish_user_paths
status is-interactive; and pyenv init - | source
status is-interactive; and jenv init - | source

fish_add_path /opt/homebrew/bin
eval (/opt/homebrew/bin/brew shellenv)
set prefix (brew --prefix)

fish_add_path $HOME/.nodebrew/current/bin
fish_add_path /opt/homebrew/opt/libpq/bin
#
set -gx PKG_CONFIG_PATH \
    "/opt/homebrew/opt/bzip2/lib/pkgconfig" \
    "/opt/homebrew/opt/llvm/lib/pkgconfig" \
    "/opt/homebrew/opt/hdf5/lib/pkgconfig" \
    "/opt/homebrew/opt/openssl@3/lib/pkgconfig" \
    "/opt/homebrew/opt/openblas/lib/pkgconfig" \
    "/opt/homebrew/opt/lapack/lib/pkgconfig" \
    "/opt/homebrew/opt/xz/lib/pkgconfig" \
    "/opt/homebrew/opt/libssh/lib/pkgconfig" \
    "/opt/homebrew/opt/libtiff/lib/pkgconfig" \
    "/opt/homebrew/opt/eccodes/lib/pkgconfig" \
    "/opt/homebrew/opt/libomp/lib/pkgconfig" \
    "/opt/homebrew/opt/netcdf/lib/pkgconfig"
set -gx LDFLAGS "-L/opt/homebrew/lib -L/opt/homebrew/opt/netcdf/lib -L/opt/homebrew/opt/libomp/lib -L/opt/homebrew/opt/libtiff/lib"
set -gx CFLAGS "-I/opt/homebrew/include -I/opt/homebrew/opt/netcdf/include -I/opt/homebrew/opt/libomp/include -I/opt/homebrew/opt/libtiff/include"
set -gx CPPFLAGS "-I/opt/homebrew/include -I/opt/homebrew/opt/netcdf/include -I/opt/homebrew/opt/libomp/include -I/opt/homebrew/opt/libtiff/include"

set -gx HDF5_DIR /opt/homebrew/opt/hdf5
set -gx OPENBLAS /opt/homebrew/opt/openblas

set -g theme_date_format "+%Y%m%d %H:%M:%S"

set -x EDITOR nvim
set -x LSCOLORS gxfxbEaEBxxEhEhBaDaCaD
set -x LC_ALL en_US.UTF-8

set -x NODE_PATH /usr/local/lib/node_modules

alias commit='git add .; git commit; git push'
alias vi='nvim'
alias rm='trash'
alias ls='lsd'
alias tl8="tmux select-layout 'a87a,159x49,0,0[159x24,0,0{39x24,0,0,0,39x24,40,0,1,39x24,80,0,2,39x24,120,0,3},159x24,0,25{39x24,0,25,4,39x24,40,25,5,39x24,80,25,6,39x24,120,25,7}]'"
# 左に上下分割の列を N 個、右端に縦長 1 列 (ペイン数 = 2N+1)
function __tmux_split_cols_layout
    python3 -c '
import subprocess, sys

n = int(sys.argv[1])
ncols = n + 1

w, h = map(int, subprocess.check_output(
    ["tmux", "display-message", "-p",
     "#{window_width} #{window_height}"]
).split())

widths = [(w - n) // ncols + (i < (w - n) % ncols)
          for i in range(ncols)]

top = (h - 1) // 2
bottom = h - 1 - top

cols = []
x = 0

for i, cw in enumerate(widths):
    if i < n:
        cols.append(
            f"{cw}x{h},{x},0["
            f"{cw}x{top},{x},0,{i*2},"
            f"{cw}x{bottom},{x},{top+1},{i*2+1}]"
        )
    else:
        cols.append(f"{cw}x{h},{x},0,{n*2}")
    x += cw + 1

layout = f"{w}x{h},0,0" + "{" + ",".join(cols) + "}"

c = 0
for b in layout.encode():
    c = (((c >> 1) | ((c & 1) << 15)) + b) & 65535

subprocess.run(
    ["tmux", "select-layout", f"{c:04x},{layout}"],
    check=True
)
' $argv[1]
end

function tl7
    __tmux_split_cols_layout 3
end

function tl5
    __tmux_split_cols_layout 2
end

if status is-interactive
and not set -q TMUX
    tmux attach -t base; or tmux new -s base
end
set -g fish_user_paths "/opt/homebrew/opt/pcsc-lite/bin" $fish_user_paths
set -g fish_user_paths "/opt/homebrew/opt/pcsc-lite/sbin" $fish_user_paths
set -g fish_user_paths "/opt/homebrew/opt/make/libexec/gnubin" $fish_user_paths
fish_add_path /opt/homebrew/opt/influxdb@1/bin
 
# if test -d ~/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/
#     set -x SSH_AUTH_SOCK /Users/taisyo/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh
# end

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/taisyo/Downloads/google-cloud-sdk/path.fish.inc' ]; . '/Users/taisyo/Downloads/google-cloud-sdk/path.fish.inc'; end
