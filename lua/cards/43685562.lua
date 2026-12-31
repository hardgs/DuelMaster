-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43685562, "Joruri-P.U.N.K. Dangerous Gabu", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Effect Monster your opponent controls; negate its effects (until the end of this turn), then, if you control a \"P.U.N.K.\" monster, gain LP equal to that targeted monster's original ATK. Dangerous Gabu\" per turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
