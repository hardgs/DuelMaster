-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67985943, "Gem-Knight Citrine", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Must first be Fusion Summoned. If this card attacks or is attacked, your opponent cannot activate cards or effects until the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
