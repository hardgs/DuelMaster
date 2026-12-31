-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60237530, "Dual Avatar Fists - Armored Ah-Gyo", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can target 1 Attack Position monster your opponent controls; destroy it, also this card cannot attack directly for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a \"Dual Avatar\" Fusion Monster that was Fusion Summoned using an Effect Monster as material, all \"Dual Avatar\" Fusion Monsters you control gain 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "dual avatar" }, kind = "monster", isEffect = true }, t, g) end,
  }
end)
