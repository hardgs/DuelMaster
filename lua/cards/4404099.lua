-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4404099, "The Dragon Dwelling in the Deep", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is removed from the field, all Fish-Type and Sea Serpent-Type monsters you control gain 200 ATK for each Ocean Counter on this card, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Sea Serpent", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
