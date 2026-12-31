-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11270236, "Invoked Elysium", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Invoked\" monster you control or in your Graveyard; banish it and all monsters your opponent controls with the same Attribute as that monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "invoked" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
