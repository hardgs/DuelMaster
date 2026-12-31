-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58569561, "Aromage Rosemary", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you gain LP: Target 1 face-up monster on the field; change its battle position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
