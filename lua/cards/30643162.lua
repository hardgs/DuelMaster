-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30643162, "Strike Slash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster you control declares an attack: Until the End Phase, that monster gains 700 ATK, also, if it attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
