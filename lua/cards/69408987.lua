-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69408987, "Spider Web", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "If a monster declares an attack, it is changed to Defense Position at the end of the Damage Step. It cannot change its battle position until the End Phase of its controller's next turn, while this card remains on the field.",
    condition = function(g) return (g.attack ~= nil) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
