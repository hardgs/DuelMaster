-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58446973, "Infernoid Decatron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can send 1 \"Infernoid\" monster from your Deck to the Graveyard, except \"Infernoid Decatron\", and if you do, increase this card's Level by the Level of the sent monster, and if you do that, this card's name becomes that monster's, and replace this effec",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "infernoid" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
