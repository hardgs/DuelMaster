-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90953320, "T.G. Hyper Librarian", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a monster is Synchro Summoned: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
