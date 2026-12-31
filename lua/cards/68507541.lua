-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68507541, "Amazoness Pet Liger", function(c)
  c:ignition{
    range = { "monster" },
    description = "Once per battle, if this card attacks, during damage calculation: You can make this card gain 500 ATK during that damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If your \"Amazoness\" monster attacked an opponent's monster, after damage calculation: You can target 1 face-up monster your opponent controls; it loses 800 ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -800, dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls cannot attack \"Amazoness\" monsters you control, except this one.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
end)
