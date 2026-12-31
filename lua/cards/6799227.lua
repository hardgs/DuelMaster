-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6799227, "Half Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During damage calculation, if a monster you control is being attacked: Target that monster you control; that target gains ATK equal to half the original ATK of the attacking monster, until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
