-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1344018, "Time Pendulumgraph", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent cannot target Spellcaster-Type monsters you control with Trap Cards or effects. You can target 1 \"Magician\" Pendulum Monster Card in your Monster Zone or Pendulum Zone, and 1 card your opponent controls; destroy them. Then, if this effect did not destroy 2 cards, you can send 1 card on",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { names = { "magician" }, race = "Spellcaster", kind = "trap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 2, max = 2 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
