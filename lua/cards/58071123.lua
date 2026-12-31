-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58071123, "Oxygeddon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle with a Pyro monster and sent to the GY: Each player takes 800 damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      g:damage(g.player, 800)
      g:damage(g.opponent, 800)
    end,
  }
end)
