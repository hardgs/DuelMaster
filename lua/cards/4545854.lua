-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4545854, "Xyz Territory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When an Xyz Monster battles another monster, that Xyz Monster gains 200 ATK & DEF x its Rank, during damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
