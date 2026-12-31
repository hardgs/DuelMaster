-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8873112, "Artifact Chakram", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Set this card from your hand to your Spell & Trap Zone as a Spell Card.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when a card or effect is activated that would destroy a Spell/Trap Card(s) you control, while this card is in your hand: You can return 1 Set Spell/Trap Card you control to the hand; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
