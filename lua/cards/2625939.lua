-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2625939, "Spool Code", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares a direct attack, while you have 3 or more Cyberse monsters in your GY: Negate the attack, then, you can Special Summon up to 3 \"Spool Tokens\" (Cyberse/LIGHT/Level 1/ATK 0/DEF 0) in Defense Position. These Tokens cannot be Tributed for a Tribute Summon.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "token", count = 1, name = "up to 3 \"Spool Tokens", atk = 0, def = 0, level = 1, attribute = "LIGHT", pos = "defense" })
    end,
  }
end)
