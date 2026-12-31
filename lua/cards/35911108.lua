-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35911108, "Launcher Commander", function(c)
  c:continuous{
    range = { "monster" },
    description = "All other Cyberse monsters you control gain 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Cyberse", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 Cyberse monster, then target 1 face-up monster your opponent controls; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Cyberse", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
