-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29374928, "Armored Bitron", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Link-3 or higher Link Monster you control is destroyed by battle or an opponent's card effect, while this card is in your GY: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster", isLink = true }, g.event.card, g)) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
