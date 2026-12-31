-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9547962, "Euler's Circuit", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Your opponent's monsters cannot attack if you control 3 or more \"Tindangle\" monsters.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: You can target 1 \"Tindangle\" monster you control; give control of it to your opponent.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "tindangle" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "opponent" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY and discard 1 \"Tindangle\" card; add 1 \"Euler's Circuit\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "tindangle" } } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "euler's circuit" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
