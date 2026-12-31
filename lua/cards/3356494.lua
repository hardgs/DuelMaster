-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3356494, "Galaxy-Eyes Solflare Dragon", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "2 LIGHT monsters, including a monster with 2000 or more ATK\nIf this card is Link Summoned: You can target 1 \"Photon\" or \"Galaxy\" monster in your GY; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "photon", "galaxy" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase (Quick Effect): You can discard 1 \"Photon\" card and 1 \"Galaxy\" card, OR discard 1 \"Galaxy-Eyes Photon Dragon\", then target 1 Special Summoned monster your opponent controls; destroy it.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "photon", "galaxy" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
