-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41753322, "Sauropod Brachion", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card face-up by Tributing 1 Dinosaur-Type monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dinosaur", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can change this card to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flip_summoned",
    mandatory = true,
    description = "If this card is Flip Summoned: Change all other monsters on the field to face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
