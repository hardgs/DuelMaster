-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55051920, "Orcustrated Core", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 monster from your field or GY, then target 1 \"Orcust\" or \"World Legacy\" card you control, except \"Orcustrated Core\"; neither player can target it with card effects this turn (even if this card leaves the field). If other \"Orcust\" and/or \"World Legacy\" card(s) you cont",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "orcust", "world legacy", "orcustrated core" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
