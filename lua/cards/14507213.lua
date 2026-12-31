-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14507213, "Synchro Material", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster your opponent controls; you can use that monster as Synchro Material this turn, as if you controlled it. You cannot conduct your Battle Phase the turn you activate this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
