-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76078185, "Heretical Phobos Covos", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Effect Monster your opponent controls; negate its effects, then if it battled this turn, you can take control of it until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card battles a monster, neither can be destroyed by that battle.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
