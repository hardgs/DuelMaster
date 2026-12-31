-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37405032, "Trickstar Aqua Angel", function(c)
  c:continuous{
    range = { "monster" },
    description = "(This card is always treated as a \"Marincess\" card.)\nLink Monsters that point to this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "hand" },
    description = "If you control a \"Trickstar\" or \"Marincess\" monster: You can Special Summon this card from your hand or GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY as Link Material: You can look at all cards in your opponent's hand and all Set cards they control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
