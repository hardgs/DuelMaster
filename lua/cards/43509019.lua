-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43509019, "Toon Defense", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack targeting a face-up Level 4 or lower Toon Monster you control: You can make the attack a direct attack instead.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
