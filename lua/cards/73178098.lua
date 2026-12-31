-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73178098, "Ego Boost", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When a monster declares an attack: Target 1 face-up monster on the field; it gains 1000 ATK until the end of the Battle Phase.",
    condition = function(g) return (g.attack ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
