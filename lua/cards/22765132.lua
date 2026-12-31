-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22765132, "Performapal Call", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares a direct attack: Target that attacking monster; negate the attack, and if you do, add up to 2 \"Performapal\" monsters from your Deck to your hand, whose total DEF is less than or equal to the ATK of the targeted monster. Until the end of your next turn after this c",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "performapal" }, kind = "monster" }, n = { min = 1, max = 2 } }, reveal = true })
    end,
  }
end)
