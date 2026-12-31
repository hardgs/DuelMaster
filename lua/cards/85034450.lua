-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85034450, "Speedroid Pachingo-Kart", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 Machine-Type monster, then target 1 monster on the field; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Machine", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
