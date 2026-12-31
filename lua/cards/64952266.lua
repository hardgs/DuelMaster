-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64952266, "Against the Wind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 \"Blackwing\" monster in your Graveyard. Take damage equal to the ATK of the selected monster, and add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
