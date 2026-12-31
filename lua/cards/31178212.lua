-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31178212, "Majespecter Unicorn - Kirin", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Pendulum Monster in your Monster Zone and 1 monster your opponent controls; return them to the hand(s).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted or destroyed by your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
end)
