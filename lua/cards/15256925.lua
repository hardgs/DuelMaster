-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15256925, "Chaos Scepter Blast", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control a Level 8 or higher Spellcaster-Type monster: Banish 1 card on the field face-down.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If this card in its owner's Spell & Trap Zone is destroyed by an opponent's card effect: You can Special Summon 1 \"Magician of Black Chaos\" or \"Dark Magician of Chaos\" from your Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magician of black chaos", "dark magician of chaos" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
