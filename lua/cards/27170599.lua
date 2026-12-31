-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27170599, "Ghostrick or Treat", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Ghostrick\" Field Spell or a \"Ghostrick\" Link Monster: You can target 1 face-up monster your opponent controls; your opponent can pay 2000 LP to make this card's effect \"Set this card instead of sending it to the GY after activation\", otherwise, for the rest of this turn, that face-",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
