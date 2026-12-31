-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(212652, "Trap of the Poisonous Scorpion", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack: Destroy it, then inflict 300 damage to your opponent.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
