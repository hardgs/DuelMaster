-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57201737, "Leodrake's Mane", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up \"Naturia\" monster you control. Its ATK becomes 3000, and its effects are negated, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 3000 })
    end,
  }
end)
