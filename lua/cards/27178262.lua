-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27178262, "Cunning of the Six Samurai", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 face-up \"Six Samurai\" monster you control to the Graveyard, then target 1 \"Six Samurai\" monster in either player's Graveyard; Special Summon that target.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "six samurai" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { names = { "six samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
