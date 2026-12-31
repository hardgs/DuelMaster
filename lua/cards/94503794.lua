-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94503794, "Kerzebs, the Gaoled Glutton", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 700 ATK for each material attached to it. Once per Chain, when a Normal or Quick-Play Spell Card is activated (Quick Effect): You can attach that card on the field to this face-up card, and if you do, this card is unaffected by that activated card. During the End Phase: You can Set 1 Spell Car",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
