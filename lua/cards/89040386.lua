-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89040386, "Blackwing - Backlash", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares a direct attack while you have 5 or more \"Blackwing\" monsters in your Graveyard: Destroy all monsters your opponent controls.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
