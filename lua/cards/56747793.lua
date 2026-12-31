-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56747793, "United We Stand", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The equipped monster gains 800 ATK/DEF for each face-up monster you control.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
