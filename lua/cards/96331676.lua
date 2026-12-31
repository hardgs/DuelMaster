-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96331676, "Crystal Raigeki", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 1 \"Crystal Beast\" card from your Spell & Trap Card Zone to the Graveyard to target 1 card your opponent controls; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
