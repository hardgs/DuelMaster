-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90980792, "Dark Jeroid", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Summoned: Target 1 face-up monster on the field; it loses 800 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -800, dur = "end_turn" })
    end,
  }
end)
