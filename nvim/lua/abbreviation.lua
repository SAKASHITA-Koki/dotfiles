
local abbrev = {


  c = {
    ss = {
      "sp <BAR> term",
      "Open terminal in new horizontal split window"
    },
    vv = {
      "vsp <BAR> term",
      "Open terminal in new vertical split window"
    },
    ww = {
      "wa",
      "Write all"
    },
    qq = {
      "qa",
      "Quit all"
    },
    vh = {
      "vert help",
      "Open help in new vertical split window"
    },
    dd = {
      "lua require('wipeout').hidden({ keep_layout = true })",
      "Delete all hidden buffers"
    },
    da = {
      "lua require('wipeout').all()",
      "Delete all buffers"
    },
    bd = {
      "bp <BAR> sp <BAR> bn <BAR> bd",
      "Delete current buffer without closing window"
    },
  }


}


for mode, abbreviations in pairs(abbrev) do
  for key, abbreviation in pairs(abbreviations) do
    vim.cmd(mode .. "abbrev" .. " " .. key .. " " .. abbreviation[1])
  end
end

