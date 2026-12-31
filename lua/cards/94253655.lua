-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94253655, "Plunder Patrollship Brann", function(c)
  c:continuous{
    range = { "monster" },
    description = "All other Fiend monsters you control gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Fiend", kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Plunder Patroll\" card, then target 1 Spell/Trap your opponent controls; banish it, then you can add 1 \"Plunder Patroll\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "plunder patroll" } } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "plunder patroll" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
