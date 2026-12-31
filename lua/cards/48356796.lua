-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48356796, "Mystical Cards of Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You cannot use 1 of your Spell & Trap Card Zones. During your Draw Phase, if you control another \"Mystical Cards of Light\", you can draw 2 cards instead of 1 for your normal draw.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
