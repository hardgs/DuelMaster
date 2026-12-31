-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95503687, "Lumina, Lightsworn Summoner", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 card, then target 1 Level 4 or lower \"Lightsworn\" monster in your GY; Special Summon that target.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "lightsworn" }, kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Send the top 3 cards of your Deck to the GY.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 3 })
    end,
  }
end)
