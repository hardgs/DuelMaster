-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31834488, "Book of Lunar Eclipse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card, then target 2 face-up monsters on the field; change them to face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
