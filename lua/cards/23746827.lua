-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23746827, "Million-Century Ice Prison", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if a monster(s) you control leaves the field by an opponent's monster effect, except by being destroyed: Activate 1 of these effects; \u{25cf} End the Main Phase.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
