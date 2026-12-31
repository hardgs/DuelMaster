-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27346636, "Gladiator Beast Heraklinos", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "(You do not use \"Polymerization\".) During either player's turn, when a Spell/Trap Card is activated: You can discard 1 card; negate the activation and destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
