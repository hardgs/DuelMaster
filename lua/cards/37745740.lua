-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37745740, "Performapal Bowhopper", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 \"Performapal\" monster; inflict damage to your opponent equal to the Level it had on the field x 100 (original Level, if face-down).",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "performapal" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 100 })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 \"Performapal\" monster, then target 1 \"Performapal\" monster in your Graveyard other than the Tributed monster; add it to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "performapal" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "performapal" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
