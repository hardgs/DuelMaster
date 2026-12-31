-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47805931, "Number 20: Giga-Brilliant", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card; all face-up monsters you currently control gain 300 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
