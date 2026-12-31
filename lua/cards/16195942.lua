-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16195942, "Dark Rebellion Xyz Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 2 materials from this card, then target 1 face-up monster your opponent controls; its ATK becomes half its current ATK, and if it does, this card gains that lost ATK.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
end)
