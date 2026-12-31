-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20248754, "Plunder Patrollship Moerk", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Plunder Patroll\" card, then target 1 Effect Monster your opponent controls; banish it, then you can add 1 \"Plunder Patroll\" Spell/Trap from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "plunder patroll" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "plunder patroll" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
