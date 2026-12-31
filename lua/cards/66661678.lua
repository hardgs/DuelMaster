-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66661678, "Royal Knight of the Ice Barrier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "When this card is Tribute Summoned, Special Summon 1 \"Ice Coffin Token\" (Aqua-Type/WATER/Level 1/ATK 1000/DEF 0) in Attack Position to your opponent's side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Ice Coffin", atk = 0, def = 0, level = 1, attribute = "WATER" })
    end,
  }
end)
