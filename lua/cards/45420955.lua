-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45420955, "Groza, Tyrant of Thunder", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase (Quick Effect): You can target 1 Effect Monster on the field; discard 1 monster, and if you do, negate that monster's effect until the end of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Fiend monster(s) is sent from the hand to your GY (except during the Damage Step): You can apply 1 of the following effects to this card, until the end of this turn.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
