-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26099457, "Falling Current", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up monster you control and declare a Level between 1 and 3; it becomes that Level.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
