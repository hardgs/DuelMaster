-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66457138, "Fluffal Leo", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: It gains 500 ATK until the end of the Battle Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
