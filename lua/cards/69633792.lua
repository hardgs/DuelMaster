-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69633792, "Evolsaur Terias", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned by the effect of an \"Evoltile\" monster: This card loses 500 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
