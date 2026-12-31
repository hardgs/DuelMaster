-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65472618, "Dragodies, the Empowered Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card in its owner's Monster Zone is destroyed by your opponent's attack or card effect: You can add 1 Warrior or Spellcaster-Type monster with 2000 or less ATK from your Deck to your hand, except \"Dragodies, the Empowered Warrior\", during the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", kind = "monster", atkMax = 2000 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
