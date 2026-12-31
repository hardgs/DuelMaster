-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74875003, "Ra's Disciple", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned: You can Special Summon up to 2 \"Ra's Disciple\" from your hand and/or Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "ra's disciple" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
