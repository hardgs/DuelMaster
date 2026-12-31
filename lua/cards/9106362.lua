-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9106362, "Performapal Gongato", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares a direct attack: You can activate this effect; you take no battle damage from that battle (even if this card leaves the field).",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
