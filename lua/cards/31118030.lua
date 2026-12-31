-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31118030, "Prediction Princess Arrowsylph", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can add 1 Ritual Spell Card from your Deck or Graveyard to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { kind = "spell", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
