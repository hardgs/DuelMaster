-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28168762, "Sunvine Gardna", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a \"Sunavalon\" Link Monster you control leaves the field by card effect: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle: End the Battle Phase after the Damage Step.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
