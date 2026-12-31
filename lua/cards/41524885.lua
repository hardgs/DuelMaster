-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41524885, "Exosister Asophiel", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    mandatory = true,
    description = "If this card is Xyz Summoned using an \"Exosister\" monster as material: Neither player can activate card effects in the GY this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card, then target 1 monster your opponent controls; return it to the hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
