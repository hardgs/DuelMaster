-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62098216, "Evil\u{2605}Twins Ki-sikil & Lil-la", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can activate this effect; if your opponent controls 3 or more cards, they must send cards to the GY so they control 2 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you have a \"Ki-sikil\" monster in your GY and you have a \"Lil-la\" monster in your GY, this card gains 2200 ATK/DEF.",
    stat = { atk = 2200, def = 2200 },
  }
end)
