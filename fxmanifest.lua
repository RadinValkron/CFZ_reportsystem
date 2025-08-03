fx_version 'cerulean'
games { 'gta5' }

author 'AlirezaCFZ'
description "the Best Admin System for Fivem"
version '1.0.0'


client_scripts {
    'config/shared_config.lua',
    'config/client_config.lua',
    'Language/lan.lua',
    'client/*.lua',

}
server_scripts {
    '@mysql-async/lib/MySQL.lua',
    'config/server_config.lua',
    'config/shared_config.lua',
    'Language/lan.lua',
    'server/*.lua',



}


ui_page {
    'ui/index.html'
}

files {
    "ui/**",
}

-- shared_script { '@es_extended/imports.lua' }

server_exports {
    "CFZ_GET_ADMIN_XP",   --(id)
    "CFZ_CLEAN_ADMIN_XP", --(id)
    "CFZ_ADD_ADMIN_XP",   -- (id , num)
    "CFZ_REMOVE_ADMIN_XP" -- (id , num)

}
