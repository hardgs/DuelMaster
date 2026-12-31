-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64655485, "Elemental HERO Brave Neos", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle: You can add 1 Spell/Trap from your Deck to your hand that specifically lists the card \"Elemental HERO Neos\" in its text.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
