-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78202553, "Subterror Behemoth Stalagmo", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: You can discard 1 \"Subterror\" monster, and if you do, draw 2 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a face-up monster you control is flipped face-down, if you control no face-up monsters: You can Special Summon this card from your hand in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can change this card to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
