-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93377803, "Solitary Sword of Poison", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a monster you control. If you control a monster other than the equipped monster, send this card to the GY. You can only control 1 \"Solitary Sword of Poison\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
