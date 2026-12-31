-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70551291, "Black Luster Soldier - Legendary Swordsman", function(c)
  c:ignition{
    range = { "hand" },
    description = "During your Draw Phase, before you draw: You can reveal this card in your hand; give up your normal draw this turn, and if you do, add 1 Ritual Spell from your Deck to your hand.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this attacking card, that was Ritual Summoned using a Normal Monster, destroys an opponent's monster by battle: You can shuffle all cards your opponent controls into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
