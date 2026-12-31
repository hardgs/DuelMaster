-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34761062, "Heavy Knight of the Flame", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is treated as a Normal Monster while face-up on the field or in the Graveyard. While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with this effect.\n\u{25cf} At the start of the Damage Step, if this card attacked a Special Summoned monste",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
