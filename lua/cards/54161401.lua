-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54161401, "Naturia Rock", function(c)
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    description = "When a Trap Card is activated, you can send the top card of your Deck to the Graveyard to Special Summon this card from your hand.",
    condition = function(g) return (g.chainLink ~= nil) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
