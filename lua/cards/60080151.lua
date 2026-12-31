-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60080151, "Memory of an Adversary", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack: You take damage equal to the attacking monster's ATK, and if you do, banish that monster.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase of your opponent's next turn, Special Summon that monster to your side of the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
