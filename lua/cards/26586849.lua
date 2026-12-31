-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26586849, "Royal Prison", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Monsters cannot be Special Summoned from the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
