-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65743242, "Call of the Earthbound", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack: You choose the target of the attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
