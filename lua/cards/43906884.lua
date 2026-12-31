-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43906884, "Blackwing - Boobytrap", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this Set card is destroyed by your opponent's card effect while you control a face-up \"Blackwing\" monster, inflict 1000 damage to your opponent and draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
