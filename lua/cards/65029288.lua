-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65029288, "Performapal Odd-Eyes Metal Claw", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card was Fusion Summoned with \"Polymerization\", it is unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: All monsters you currently control gain 300 ATK until the end of the Battle Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
