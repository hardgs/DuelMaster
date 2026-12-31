-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27541563, "Altergeist Protocol", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "The activation and effects of \"Altergeist\" cards activated on your field cannot be negated. When your opponent activates a monster effect: You can send 1 other face-up \"Altergeist\" card you control to the GY; negate the activation, and if you do, destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "altergeist" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
