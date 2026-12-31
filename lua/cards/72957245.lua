-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72957245, "Adamancipator Signs", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Target 1 Rock monster in your GY; Special Summon it in Defense Position, then, if you Special Summoned an \"Adamancipator\" monster by this effect, you can take 1 Level 4 or lower Rock monster from your Deck and place it on top of your Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Rock", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
