-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(242146, "Ballista of Rampart Smashing", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    description = "If the equipped monster attacks a face-down Defense Position monster, it gains 1500 ATK during damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
    end,
  }
end)
