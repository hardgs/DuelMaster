-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17449108, "Nobleman of Extermination", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select, destroy, and remove from play 1 face-down Spell or Trap Card. If it was a Trap Card, both players must remove from play all copies of that card from their Decks.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
