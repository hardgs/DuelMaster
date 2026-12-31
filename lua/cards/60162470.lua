-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60162470, "Zero Extra Link", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by targeting 1 Link Monster you control that is co-linked to a Link Monster in the Extra Monster Zone. The targeted monster gains 800 ATK for each Link Monster on the field. If a Link Monster is Link Summoned using the targeted monster as material: That Link Monster gains the same",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
