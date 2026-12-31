-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70368879, "Upstart Goblin", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Draw 1 card, then your opponent gains 1000 LP.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
