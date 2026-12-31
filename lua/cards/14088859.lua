-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14088859, "Neos Fusion", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Special Summon 1 Fusion Monster from your Extra Deck that lists exactly 2 monsters as material, including \"Elemental HERO Neos\", by sending those monsters from your hand, Deck, or field, ignoring its Summoning conditions. For the rest of this turn after this card resolves, you cannot Special Summon ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "hand" }, filter = { names = { "elemental hero neos" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
