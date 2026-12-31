-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72083436, "Pegasus Wing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have a Union monster in your GY: Target any number of \"Valkyrie\" monsters you control; those monsters can attack directly this turn, but if they do so using this effect, their battle damage inflicted to your opponent is halved.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "monster", who = "me", filter = { names = { "valkyrie" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
