-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24151924, "G Golem Invalid Dolmen", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 Cyberse monster; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Cyberse", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this co-linked card is destroyed: You can negate the effects of all face-up cards your opponent currently controls.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
