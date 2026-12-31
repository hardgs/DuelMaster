-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18326736, "Tellarknight Ptolemaeus", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain, during either player's turn: You can detach 3 Xyz Materials from this card; Special Summon from your Extra Deck, 1 Xyz Monster that is 1 Rank higher than this card, except a \"Number\" monster, by using this face-up card you control as the Xyz Material.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
