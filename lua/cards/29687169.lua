-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29687169, "Arnis, the Empowered Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card you control is destroyed by battle with an opponent's attacking monster and sent to your Graveyard: You can Special Summon 1 Spellcaster-Type monster with 1500 or less ATK from your Deck in Attack Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
