-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43912676, "Celestia", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Wyrm-Type monsters gain 300 ATK and DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ race = "Wyrm", kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 3 Wyrm-Type monsters from your Graveyard, then target 1 card on the field; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { race = "Wyrm", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
