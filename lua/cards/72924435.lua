-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72924435, "Periallis, Empress of Blossoms", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon 1 Level 5 or higher Plant monster from your hand or GY in Defense Position, except \"Periallis, Empress of Blossoms\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Plant", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
