-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81096431, "Drake Shark", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "added_to_hand",
    description = "If this card is added to your hand, except by drawing it: You can Special Summon this card.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
