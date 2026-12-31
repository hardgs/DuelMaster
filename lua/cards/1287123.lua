-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1287123, "Prime Material Falcon", function(c)
  c:ignition{
    range = { "hand" },
    description = "When an Effect Monster's effect to destroy a Spell or Trap Card(s) on the field is activated, you can send 1 card from your hand to the Graveyard to negate its activation and destroy the card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
