-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91650245, "Sylvan Blessing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Place 1 card from your hand on either the top or bottom of the Deck, and if you do, Special Summon 1 \"Sylvan\" monster from your hand or Graveyard. It is unaffected by other card effects this turn. Place it on either the top or bottom of the Deck during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "sylvan" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
