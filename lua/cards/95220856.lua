-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95220856, "Vengeful Bog Spirit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monsters cannot attack the turn they are Summoned.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
