-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47349116, "Timestar Magician", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Must first be Xyz Summoned with the above Xyz Materials. Once per turn: You can detach 1 Xyz Material from this card; add to your hand, 1 DARK Spellcaster-Type monster from your Deck, Graveyard, or face-up from your Extra Deck. Once per turn, if a Pendulum Monster Card(s) in your Monster Zone or Pen",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
