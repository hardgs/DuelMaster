-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11102908, "Shien's Castle of Mist", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a \"Six Samurai\" monster is attacked, the attacking monster loses 500 ATK during damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
