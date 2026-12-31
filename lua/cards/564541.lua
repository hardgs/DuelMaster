-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(564541, "Totem Dragon", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card is in your Graveyard during your Standby Phase and you control no monsters, you can Special Summon this card in Attack Position.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned with this effect, remove it from play when it is removed from the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
