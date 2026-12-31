-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25163979, "World Legacy's Nightmare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects; \u{25cf} Move 1 \"Knightmare\" monster you control to another of your Main Monster Zones.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
