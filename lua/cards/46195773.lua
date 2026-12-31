-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46195773, "Turbo Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack on a Level 6 or higher Synchro Monster: Halve the ATK of the attack target until the end of the Damage Step.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card cannot be targeted by the effects of Level 6 or lower monsters.",
    props = { "cannot_be_targeted" },
  }
end)
