-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94561645, "Counter Gate", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares a direct attack: Negate the attack, and if you do, draw 1 card, then if it is a monster, immediately after this effect resolves, you can Normal Summon it in face-up Attack Position.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
