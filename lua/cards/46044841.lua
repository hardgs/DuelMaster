-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46044841, "Gusto Falco", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up card on the field is sent to the Graveyard, except by battle: You can Special Summon 1 \"Gusto\" monster from your Deck in face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gusto" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
