-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80208323, "Interplanetarypurplythorny Beast", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When a monster you control is destroyed by battle and sent to the Graveyard, while this card is in your Graveyard: You can Special Summon this card from your Graveyard.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster" }, g.event.card, g)) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
