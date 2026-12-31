-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61641818, "Virtual World Dragon - Longlong", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects while it has Xyz Material.",
    props = { "cannot_be_targeted" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates the effect of a monster with an Attribute that is not on their field, while they control a face-up monster (Quick Effect): You can detach 2 materials from this card; negate the activation.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
