-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30270176, "Crimson Nova the Dark Cubic Lord", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other monsters' activated effects, whose original ATK is 3000 or less.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this attacking card destroys a monster by battle: You can activate this effect; this card can make a second attack during this Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: Each player takes 3000 damage.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      g:damage(g.player, 3000)
      g:damage(g.opponent, 3000)
    end,
  }
end)
