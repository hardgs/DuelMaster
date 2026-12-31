-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51275027, "The Unhappy Maiden", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "When this card is sent to the Graveyard as a result of battle, the Battle Phase for that turn ends immediately.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
