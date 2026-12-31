-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35255456, "Miracle Contact", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle into the Deck, from your hand, field, or GY, the Fusion Materials that are listed on an \"Elemental HERO\" Fusion Monster that lists \"Elemental HERO Neos\" as Fusion Material, then Special Summon that Fusion Monster from your Extra Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
