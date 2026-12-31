-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57409948, "Bombardment Beetle", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Pick up and see 1 face-down Defense Position Monster Card on your opponent's side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If it is an Effect Monster, destroy it (its Flip Effect is not activated), and if the card is not, return it to its original position.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
