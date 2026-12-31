-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5208118, "Solving for Pendulum", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Standby Phase: Place 1 T Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "T", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Pendulum Monster in your Main Monster Zone; for each T Counter on this card, move that Pendulum Monster to an adjacent (horizontal) Monster Zone, 1 move at a time. Then, after you have finished moving, destroy all Fusion or Xyz Monsters your opponent controls in the s",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", isFusion = true, isXyz = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
