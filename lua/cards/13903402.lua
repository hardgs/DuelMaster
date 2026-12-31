-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13903402, "Mardel, Generaider Boss of Light", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Generaider\" card or 1 Plant monster from your Deck to your hand, except \"Mardel, Generaider Boss of Light\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "generaider" }, race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
