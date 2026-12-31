-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20934852, "Marincess Aqua Argonaut", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is in the Extra Monster Zone, your opponent's monsters cannot attack any monsters, except this one.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can target 1 WATER monster you control and 1 card your opponent controls; return them to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { attribute = "WATER", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During your opponent's turn, when a Spell/Trap Card or effect is activated on the field (Quick Effect): You can Special Summon 1 of your \"Marincess\" Monster Cards equipped to this card, and if you do, negate that activated effect.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "marincess" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
