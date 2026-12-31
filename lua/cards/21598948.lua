-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21598948, "Fairy Box", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When your opponent's monster declares an attack: Toss a coin and call it. If you call it right, the attacking monster's ATK becomes 0 until the end of the Battle Phase.During each of your Standby Phases, pay 500 Life Points or destroy this card.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
