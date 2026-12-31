-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43973174, "The Flute of Summoning Dragon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon up to 2 Dragon monsters from your hand. \"Lord of D.\" must be on the field to activate and to resolve this effect.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
