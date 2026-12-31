-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94515289, "Frozen Fitzgerald", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard, while you control no monsters, you can discard 1 card to Special Summon this card from the Graveyard in face-up Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { faceUp = true } })
    end,
  }
end)
