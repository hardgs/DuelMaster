-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98719226, "Alien Warrior", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard, place 2 A-Counters on the monster that destroyed it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 2, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
