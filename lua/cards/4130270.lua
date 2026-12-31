-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4130270, "G.B. Hunter", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cards on the field cannot be returned to the Deck.",
  }
end)
