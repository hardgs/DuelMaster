-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10113611, "Wattuna", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly.",
    props = { "direct_attack" },
  }
  c:ignition{
    range = { "hand" },
    description = "At the end of the Damage Step, if your monster inflicts battle damage to your opponent: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent by a direct attack: You can Tribute this card on the field and 1 or more non-Tuner monsters from your hand and/or face-up field, and Special Summon 1 \"Watt\" Synchro Monster from your Extra Deck whose Level equals the total Levels of those Tribut",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "watt" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
