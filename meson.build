project('lcurses', 'c', meson_version: '>=1.9.0')

add_project_arguments('-Wno-unused-function', language: 'c')
add_project_arguments('-Wno-string-plus-int', language: 'c')

cc = meson.get_compiler('c')
pkgconfig = import('pkgconfig')

ncurses_dep = dependency('ncurses')

which_lua = get_option('lua')

if which_lua == 'luajit'
  install_cmod = get_option('prefix') / 'lib/lua/5.1'
  install_mod = get_option('prefix') / 'share/lua/5.1'
else
  install_cmod = get_option('prefix') / 'lib/lua/' + which_lua.replace('lua', '')
  install_mod = get_option('prefix') / 'share/lua/' + which_lua.replace('lua', '')
endif

cmod_override = get_option('lua-module-directory')
if cmod_override != ''
  install_cmod = cmod_override
endif

mod_override = get_option('lua-script-directory')
if mod_override != ''
  install_mod = mod_override
endif

dep_name = which_lua
if build_machine.system() == 'openbsd'
  dep_name = dep_name.replace('.', '')
endif

lua_dep = dependency(dep_name)

lcurses_srcs = '''
ext/curses.c
'''.split()

lcurses_inc = include_directories('ext', 'ext/include')

lcurses_lib = shared_library('curses_c',
  lcurses_srcs,
  name_prefix: '',
  include_directories: [lcurses_inc],
  dependencies: [ncurses_dep, lua_dep],
  install: true,
  install_dir: install_cmod,
)

install_data('lib/curses.lua', install_dir: install_mod)

