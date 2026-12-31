-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78211862, "Rising Energy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 card, then target 1 face-up monster on the field; that target gains 1500 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
    end,
  }
end)
