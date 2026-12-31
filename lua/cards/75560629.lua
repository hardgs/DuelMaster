-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75560629, "Flint", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster loses 300 ATK and cannot change its battle position or declare an attack.",
    stat = { atk = -300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "If this card is destroyed because the equipped monster is destroyed: Target 1 monster on the field; equip this card to that monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
