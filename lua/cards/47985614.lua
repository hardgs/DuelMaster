-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47985614, "Gadget Arms", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Select 1 \"Morphtronic\" Spell or Trap Card in your Graveyard and add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
