-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34460239, "Generation Shift", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster you control; destroy that target, then add 1 card with the same name as the destroyed card from your Deck to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
