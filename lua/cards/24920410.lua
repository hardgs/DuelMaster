-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24920410, "Overwind", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up \"Wind-Up\" monster you control; its ATK and DEF are doubled, and it returns to the hand during the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "wind-up" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
