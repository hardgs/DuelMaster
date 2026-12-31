-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(876330, "Dragunity Arma Mystletainn", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card from your hand by sending 1 face-up \"Dragunity\" monster you control to the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned from the hand, you can select 1 Dragon-Type \"Dragunity\" monster in your Graveyard, and equip it to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
