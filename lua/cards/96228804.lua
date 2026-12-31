-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96228804, "Regulus, the Prince of Endymion", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card is in your hand: You can reveal 1 other Spellcaster monster in your hand; you lose LP equal to the revealed monster's Level x 300, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can add 1 Spell that mentions \"Regulus, the Prince of Endymion\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "regulus, the prince of endymion" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
