-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38844957, "Urgent Ritual Art", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "summoned",
    description = "If you control no Ritual Monsters: Banish 1 Ritual Spell from your hand or GY; this card's effect becomes that card's effect that Ritual Summons a monster when the card is activated.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "hand" }, filter = { kind = "spell", isRitual = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
