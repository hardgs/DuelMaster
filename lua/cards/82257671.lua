-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82257671, "Gatchiri @Ignister", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "The first time each Cyberse monster you control would be destroyed by a card effect each turn, it is not destroyed. You can only use each of the following effects of \"Gatchiri @Ignister\" once per turn.\n\u{25cf} You can target 1 Cyberse Effect Monster you control; negate its effects, and if you do, Special ",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
