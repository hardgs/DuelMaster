-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15259703, "Toon World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by paying 1000 LP.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
