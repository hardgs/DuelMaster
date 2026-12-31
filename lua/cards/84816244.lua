-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84816244, "Datacorn", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can Special Summon 1 \"Data Acorn Token\" (Cyberse/DARK/Level 1/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Data Acorn", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
end)
