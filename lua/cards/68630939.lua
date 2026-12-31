-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68630939, "Numbers Protection", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When a Spell/Trap Card, or monster effect, is activated, while you control a \"Number\" Xyz Monster: Negate the activation, and if you do, destroy that card. If a \"Number\" Xyz Monster(s) you control is destroyed by battle or card effect, while this card is in your GY: You can Set this card, but banish",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
