-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21830679, "Clock Wyvern", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can halve this card's ATK, and if you do, Special Summon 1 \"Clock Token\" (Cyberse/WIND/Level 1/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
      kit.op(g, { op = "token", count = 1, name = "Clock", atk = 0, def = 0, level = 1, attribute = "WIND" })
    end,
  }
end)
