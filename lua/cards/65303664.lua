-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65303664, "Yellow Baboon, Archer of the Forest", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    description = "When a Beast-Type monster you control is destroyed by battle and sent to the Graveyard, you can remove from play 2 Beast-Type monsters in your Graveyard to Special Summon this card from your hand.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ race = "Beast", kind = "monster" }, g.event.card, g)) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
