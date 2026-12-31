-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88095331, "Evoltile Najasho", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card on the field is Tributed: You can Special Summon 1 \"Evolsaur\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evolsaur" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
