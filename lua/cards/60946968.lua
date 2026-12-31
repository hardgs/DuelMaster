-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60946968, "Otherworld - The \"A\" Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If your opponent's monster battles an \"Alien\" monster you control, the opponent's monster loses 300 ATK and DEF during damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
    end,
  }
end)
