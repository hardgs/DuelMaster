-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3507053, "Appliancer Dryer Drake", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be used as Link Material the turn it is Link Summoned. This linked card gains 1000 ATK. Once per turn, during your Battle Phase, if this card is co-linked (except during the Damage Step): You can switch the locations of 2 \"Appliancer\" monsters in your Main Monster Zones, including this card, ",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
