-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66401502, "Vanquish Soul Pantera", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters in your Main Monster Zone: You can Special Summon this card from your hand.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); \u{25cf} EARTH: This card cannot be destroyed by battle this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "EARTH & FIRE: Destroy all Spells/Traps in this card's column." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
