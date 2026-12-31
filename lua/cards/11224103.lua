-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11224103, "Horus the Black Flame Dragon LV6", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by Spell effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "hand" },
    description = "During the End Phase, if this card destroyed a monster by battle this turn: You can send this face-up card to the Graveyard; Special Summon 1 \"Horus the Black Flame Dragon LV8\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "horus the black flame dragon lv8" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
