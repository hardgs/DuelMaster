-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1799464, "Transcicada", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can Special Summon 1 \"Moult Token\" (Insect/EARTH/Level 3/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Moult", atk = 0, def = 0, level = 3, attribute = "EARTH" })
    end,
  }
end)
