-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77672444, "Motor Frenzy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned, or if another Machine monster(s) is Normal or Special Summoned to your field: You can activate this effect; until the end of your opponent's turn, that Normal or Special Summoned monster(s) gains ATK equal to half its original DEF, also its battle position",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Tribute Summoned card is sent to the GY: You can Special Summon 2 \"Engine Tokens\" (Machine/EARTH/Level 1/ATK 200/DEF 200) in Attack Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Engine Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
