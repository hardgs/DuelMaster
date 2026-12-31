-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76913983, "Blackwing Armed Wing", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, it gains 500 ATK during the Damage Step only, also inflict piercing battle damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
