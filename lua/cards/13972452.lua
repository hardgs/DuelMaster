-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13972452, "Majespecter Storm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 WIND Spellcaster-Type monster, then target 1 monster your opponent controls; shuffle it into the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Spellcaster", attribute = "WIND", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
