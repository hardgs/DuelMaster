-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52807032, "Dinomorphia Sonic", function(c)
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a Spell/Trap Card, while you control a \"Dinomorphia\" monster: Pay half your LP; negate the activation, and if you do, destroy that card, then, destroy 1 \"Dinomorphia\" monster you control. During damage calculation, while your LP are 2000 or less, if you would take battle",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "dinomorphia" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
