-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12694768, "Abaki", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard by battle, both players take 500 damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      g:damage(g.player, 500)
      g:damage(g.opponent, 500)
    end,
  }
end)
