-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24010609, "Sky Striker Mecha Modules - Multirole", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 other card you control; send that card to the GY, also your opponent cannot activate cards or effects in response to your Spell Card activations for the rest of this turn (even if this card leaves the field). (You can only gain the previous effect once per turn.) Once",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "grave", filter = { names = { "sky striker" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
