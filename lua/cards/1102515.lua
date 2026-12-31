-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1102515, "Dark Mimic LV3", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle and sent to the GY: Draw 1 card, but if this card was Special Summoned by the effect of \"Dark Mimic LV1\", draw 2 cards instead.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
