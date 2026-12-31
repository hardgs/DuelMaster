-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92767273, "Performapal Barracuda", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Performapal\" monster whose current ATK is different from its original ATK; it gains ATK equal to the difference until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "performapal" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
