-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22174866, "Aromage Cananga", function(c)
  c:continuous{
    range = { "monster" },
    description = "While your LP is higher than your opponent's, face-up monsters your opponent controls lose 500 ATK and DEF.",
    stat = { atk = -500, def = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster", faceUp = true }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you gain LP: Target 1 Spell/Trap Card your opponent controls; return it to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
