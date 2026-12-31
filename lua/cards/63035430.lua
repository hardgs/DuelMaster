-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63035430, "Skyscraper", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If an \"Elemental HERO\" monster attacks a monster that has a higher ATK, the attacking monster gains 1000 ATK during damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
