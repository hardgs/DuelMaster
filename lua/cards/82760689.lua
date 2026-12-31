-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82760689, "Lucky Cloud", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the End Phase, if you Summoned 2 or more \"Cloudian\" monsters with the same name this turn, draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
