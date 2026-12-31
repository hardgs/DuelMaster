-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40542825, "Familiar-Possessed - Lyna", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand or Deck) by sending 1 face-up \"Lyna the Light Charmer\" you control and 1 face-up LIGHT monster you control to the GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When Summoned this way: You can add 1 Spellcaster monster with 1500 DEF from your Deck to your hand, except \"Familiar-Possessed - Lyna\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", kind = "monster", def = 1500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card Special Summoned by its own effect attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
end)
