-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87836938, "Vylon Vanguard", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "When this card is destroyed by a card effect and sent to the Graveyard: You can draw 1 card for each Equip Card that was equipped to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
