-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93236220, "World Legacy Clash", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish 1 face-up monster you control (until the End Phase), then target 1 face-up monster your opponent controls; that target loses ATK/DEF equal to the original ATK/DEF of that banished monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
