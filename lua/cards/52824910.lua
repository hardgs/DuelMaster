-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52824910, "Kaiser Glider", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster that has the same ATK.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "If this card is destroyed and sent to the Graveyard: Target 1 monster on the field; return that target to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
