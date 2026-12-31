-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56410769, "Ripple Bird", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card, then target 1 monster on the field; change its battle position.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While all monsters you control are in Attack Position, they gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
