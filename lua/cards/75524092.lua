-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75524092, "Vicious Claw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Vicious Claw",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 300 ATK. Then, destroy 1 monster, except the one that battled the equipped monster, and inflict 600 damage to your opponent. After that, Special Summon 1 \"Evil Token\" (Fiend-Type/DARK/Level 7/ATK 2500/DEF 2500) on your opponent's side of the field. During the turn this car",
    stat = { atk = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
end)
