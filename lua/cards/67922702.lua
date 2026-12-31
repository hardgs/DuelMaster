-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67922702, "Mecha Phantom Beast Tetherwolf", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned: Special Summon 1 \"Mecha Phantom Beast Token\" (Machine/WIND/Level 3/ATK 0/DEF 0).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Mecha Phantom Beast", atk = 0, def = 0, level = 3, attribute = "WIND" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per battle, during the Damage Step, when this card battles an opponent's monster (Quick Effect): You can Tribute 1 Token; this card gains 800 ATK, until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
