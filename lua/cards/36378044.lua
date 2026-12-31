-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36378044, "Lucky Punch", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack: You can toss a coin 3 times. If the result is 3 heads, draw 3 cards, but if the result is 3 tails, destroy this card.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
