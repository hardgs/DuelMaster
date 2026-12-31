-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17749468, "Azamina", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    description = "Each time your opponent activates a card or effect, all monsters they control lose 500 ATK when it resolves.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
