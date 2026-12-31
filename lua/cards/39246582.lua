-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39246582, "Fluffal Dog", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal or Special Summoned from the hand: You can add 1 \"Edge Imp Sabres\" or 1 \"Fluffal\" monster from your Deck to your hand, except \"Fluffal Dog\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "edge imp sabres", "fluffal" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
