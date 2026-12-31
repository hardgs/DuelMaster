-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53077251, "Universal Adapter", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster your opponent controls; the ATK of all other monsters currently on the field become equal to that monster's current ATK, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
