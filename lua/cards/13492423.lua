-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13492423, "Photon Caesar", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card is Normal or Flip Summoned: You can Special Summon 1 \"Photon Caesar\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "photon caesar" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
