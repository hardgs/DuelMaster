-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86541496, "Left Arm Offering", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have 2 or more other cards in your hand: Banish your entire hand; add 1 Spell from your Deck to your hand. You cannot Set Spells/Traps during the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
