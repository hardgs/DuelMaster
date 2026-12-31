-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4807253, "Performage Flame Eater", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: Each player takes 500 damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      g:damage(g.player, 500)
      g:damage(g.opponent, 500)
    end,
  }
end)
