-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52518793, "Colosseum - Cage of the Gladiator Beasts", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Place 1 Counter on this card each time a monster is Special Summoned from either player's Deck. All \"Gladiator Beast\" monsters gain 100 ATK and DEF for each of these counters on this card.",
    stat = { atk = 100, def = 100 },
    appliesTo = function(g, t) return kit.matches({ names = { "gladiator beast" }, race = "Beast", kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card would be destroyed by a card effect, you can discard 1 \"Colosseum - Cage of the Gladiator Beasts\" to prevent this card from being destroyed.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { names = { "colosseum - cage of the gladiator beasts" } } })
    end,
  }
end)
