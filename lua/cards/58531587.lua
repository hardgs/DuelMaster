-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58531587, "Bubble Bringer", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Level 4 or higher monsters cannot attack directly. During your turn: You can send this face-up card from the field to the Graveyard to target 2 Level 3 or lower WATER monsters with the same name in your Graveyard; Special Summon those targets. Their effects are negated.",
    condition = function(g) return g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "WATER", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
