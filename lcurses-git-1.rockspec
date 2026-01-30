package = "lcurses"
version = "git-1"
description = {
  detailed = "lcurses is a C library for Lua that wraps the curses API.",
  homepage = "http://github.com/lcurses/lcurses/",
  license = "MIT/X11",
  summary = "Lua bindings for curses",
}
source = {
  url = "https://github.com/mischief/lcurses.git",
}
dependencies = {
  "lua >= 5.1, < 5.5",
}
external_dependencies = nil
build = {
  type = "command",
  build_command = "CFLAGS='$(CFLAGS)' meson setup --reconfigure --wipe -Dlua=lua$(LUA_VERSION) -Dlua-module-directory=$(LIBDIR) -Dlua-script-directory=$(LUADIR) build && ninja -C build",
  install_command = "ninja -C build install",
--[[
  type = "builtin",
  modules = {
    curses = "lib/curses.lua",
    curses_c = {
      sources = { "ext/curses.c" },
      libraries = "ncursesw",
      incdirs = { ".", "ext", "ext/include" },
    },
  },
--]]
}

