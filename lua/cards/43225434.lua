-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43225434, "Battle Fusion", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an attack is declared involving a Fusion Monster you control and an opponent's monster: That monster you control gains ATK equal to the ATK of the opponent's monster, until the end of the Damage Step. You can only activate 1 \"Battle Fusion\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
