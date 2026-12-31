-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26270847, "Performapal Silver Claw", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Performapal\" monsters you control gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "performapal" }, kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: All \"Performapal\" monsters you currently control gain 300 ATK, until the end of the Battle Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "performapal" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
