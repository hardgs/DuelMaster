-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15103313, "Self-Mummification", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 monster you control, and send it to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
