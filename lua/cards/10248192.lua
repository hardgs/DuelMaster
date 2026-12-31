-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10248192, "Hieroglyph Lithograph", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 Life Points. During the current Duel, your hand size limit becomes 7.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
