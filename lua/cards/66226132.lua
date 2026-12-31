-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66226132, "Trackblack", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 monster you control this card points to; this turn, each time it destroys an opponent's monster by battle, draw 1 card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
