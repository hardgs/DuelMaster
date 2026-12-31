-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70655556, "Spear Shark", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can increase the Levels of all Level 3 Fish-Type monsters you currently control by 1.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Fish", kind = "monster", level = 3 }, n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
