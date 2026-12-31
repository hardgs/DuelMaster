-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56433456, "The Sanctuary in the Sky", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Battle damage to the controller of a Fairy monster from a battle involving that monster becomes 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
