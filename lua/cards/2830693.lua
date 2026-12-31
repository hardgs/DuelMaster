-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2830693, "Rainbow Kuriboh", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only use each effect of \"Rainbow Kuriboh\" once per turn.\n\u{25cf} When an opponent's monster declares an attack: You can target that attacking monster; equip this card from your hand to that monster. It cannot attack.\n\u{25cf} When an opponent's monster declares a direct attack while this card is in your ",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
