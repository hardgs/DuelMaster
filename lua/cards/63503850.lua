-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63503850, "Brute Enforcer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card, then target 1 face-up card your opponent controls; your opponent can discard 1 card with the same original card type (Monster, Spell, or Trap) as that face-up card to negate this effect, otherwise destroy that face-up card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "monster" } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
