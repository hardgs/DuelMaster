-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76641981, "TG1-EM1", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster your opponent controls and 1 \"T.G.\" monster you control; switch control of both monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "t.g." }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
