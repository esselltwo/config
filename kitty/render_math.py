from kittens.tui.handler import result_handler


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    window = boss.window_id_map.get(target_window_id)
    if window is None:
        return

    if args[1:] == ["scrollback"]:
        source = "@screen_scrollback"
    elif window.text_for_selection().strip():
        source = "@selection"
    else:
        if not window.as_text().strip():
            return
        source = "@screen"

    # Stdin carries the captured text. Read the dismissal key from the overlay's tty.
    boss.launch(
        "--type=overlay", "--copy-colors",
        f"--source-window=id:{target_window_id}", f"--stdin-source={source}",
        "/bin/sh", "-c",
        '"$@"; printf "\\n\\nPress Enter to close this overlay. "; read -r unused </dev/tty',
        "render-math",
        "/home/cmcs/.local/bin/termtex", "-f", "kitty",
    )
