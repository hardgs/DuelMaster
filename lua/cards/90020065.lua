-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90020065, "Jigen Bakudan", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: After this card is flipped, Tribute it during your Standby Phase to destroy all monsters you control and inflict damage equal to half of the total ATK of the destroyed cards (excluding this monster) to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "event", n = { min = 1, max = 1 } } })
    end,
  }
end)
