-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82340056, "Offering to the Immortals", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When your opponent's monster declares a direct attack while you have 3000 or less LP: Negate the attack, and if you do, Special Summon 2 \"Ceremonial Tokens\" (Rock-Type/EARTH/Level 1/ATK 0/DEF 0), and if you do that, add 1 \"Earthbound Immortal\" card, \"Earthbound Revival\", or \"Roar of the Earthbound\" ",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "token", count = 2, name = "Ceremonial Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "earthbound immortal" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
