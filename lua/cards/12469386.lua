-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12469386, "Revival Rose", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "destroyed",
    description = "If a Level 5 or higher Plant-Type monster you control is destroyed, you can Special Summon this card from the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
