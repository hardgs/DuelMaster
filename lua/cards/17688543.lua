-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17688543, "The Deep Grave", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster in either player's GY; during your next Standby Phase, Special Summon it from the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
