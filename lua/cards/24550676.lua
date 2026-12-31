-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24550676, "Lunalight Leo Dancer", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
  c:continuous{
    range = { "monster" },
    description = "This card can make a second attack during each Battle Phase.",
    props = { "attack_twice" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the end of the Damage Step, if this card attacked a monster: You can destroy all Special Summoned monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
