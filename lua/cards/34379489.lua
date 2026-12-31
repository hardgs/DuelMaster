-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34379489, "Performapal Bubblebowwow", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "If a face-up non-Pendulum Monster(s) you control that was Special Summoned from the Extra Deck would be destroyed by battle or card effect, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned from the Extra Deck: You can activate this effect; for the rest of this turn, Pendulum Monsters you control that were Special Summoned from the Extra Deck cannot be destroyed by card effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
