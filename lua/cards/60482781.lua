-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60482781, "Mystic Swordsman LV6", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card attacked a face-down Defense Position monster: Destroy that monster, and if you do, you can place it on top of your opponent's Deck instead of sending it to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
