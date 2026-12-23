#!/usr/bin/env python3

"""
Dependencies:
    gir1.2-webkit2-4.1
    sudo apt install gir1.2-webkit2-4.1
"""

import sys
import gi
gi.require_version('Gtk', '3.0')
gi.require_version('WebKit2', '4.1')
from gi.repository import GLib, Gtk, WebKit2  # type: ignore

GLib.set_prgname("md-webview")

url = sys.argv[1] if len(sys.argv) > 1 else "about:blank"

win = Gtk.Window(title="Markdown Preview")
# win.set_wmclass("md-webview", "MdWebview")
win.connect("destroy", Gtk.main_quit)

webview = WebKit2.WebView()
webview.connect("close", lambda _: win.close())
webview.load_uri(url)

win.add(webview)
win.show_all()
Gtk.main()

