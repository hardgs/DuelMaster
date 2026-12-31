-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89809665, "Infernoble Knight Turpin", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a monster equipped with an Equip Card: You can Special Summon this card from your hand or GY, but if you Summon it from the GY, banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card is in your GY: You can target 1 Warrior monster you control; equip this card to that monster you control as an Equip Spell.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
