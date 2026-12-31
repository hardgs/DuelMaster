-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69982329, "Pendulum Shift", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 card in either player's Pendulum Zone and declare a Pendulum Scale from 1 to 10; this turn, that card becomes that Pendulum Scale.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
