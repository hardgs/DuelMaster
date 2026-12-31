-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89882100, "Night Beam", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Set Spell/Trap your opponent controls; destroy that target. Your opponent cannot activate the targeted card in response to this card's activation.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
