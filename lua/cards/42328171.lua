-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42328171, "Wind-Up Bat", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can target 1 \"Wind-Up\" monster in your Graveyard; change this face-up Attack Position card you control to face-up Defense Position, and add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "wind-up" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
