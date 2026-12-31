-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51303014, "Wattsychic Fighting Porter", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon up to 2 Level 3 or lower LIGHT monsters from your hand. If you Summoned 2 monsters with the same original Type, those monsters can attack directly this turn. If they have the same original Level, they also cannot be destroyed by battle this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { attribute = "LIGHT", kind = "monster", levelMax = 3 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
