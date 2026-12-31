-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6357341, "The Six Shinobi", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If you control 6 \"Six Samurai\" monsters with different Attributes: Skip your opponent's next turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
