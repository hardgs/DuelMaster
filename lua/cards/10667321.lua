-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10667321, "Ancient Rules", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 Level 5 or higher Normal Monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMin = 5, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
