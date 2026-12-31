-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95974848, "S-Force Orrafist", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot target any of their monsters in the same column as one of your \"S-Force\" monsters with card effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster your opponent controls activates its effect (Quick Effect): You can banish 1 \"S-Force\" card from your hand; destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
