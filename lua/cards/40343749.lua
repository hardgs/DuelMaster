-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40343749, "House Duston", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this face-up card on the field is destroyed by your opponent's card (either by battle, and it was face-up at the start of the Damage Step, or by card effect) and sent to the Graveyard: You can Special Summon any \"Duston\" monsters of your choice from your hand and/or Deck to anywhere on the fiel",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "duston" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
