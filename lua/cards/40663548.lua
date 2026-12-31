-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40663548, "Aromage Marjoram", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While your LP are higher than your opponent's, you take no battle damage from attacks involving your Plant monsters. You can only use each of the following effects of \"Aromage Marjoram\" once per turn.\n\u{25cf} When a Plant monster you control is destroyed by battle: You can Special Summon this card from yo",
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
