-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74889525, "Eldlich the Mad Golden Lord", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 Zombie monster, then target 1 face-up monster your opponent controls; take control of it, but it cannot attack or activate its effects this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Zombie", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
