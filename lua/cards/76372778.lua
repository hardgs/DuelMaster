-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76372778, "Evigishki Merrowgeist", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "After damage calculation, if this card destroys an opponent's monster by battle: You can detach 1 Xyz Material from this card; shuffle the destroyed monster into the Deck instead of sending it to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
