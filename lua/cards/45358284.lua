-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45358284, "Mirror Ladybug", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "If you control at least 1 face-up monster and have no monsters in your Graveyard, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned this way, this card's Level becomes equal to the total Levels of all other monsters you control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If the Level of this card is higher than 12, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
