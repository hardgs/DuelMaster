-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86209650, "Stray Asmodian", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard by battle, both players gain 800 Life Points.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "heal", n = 800, who = "me" })
    end,
  }
end)
