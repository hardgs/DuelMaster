-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24432029, "Genex Blastfan", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned, you can add 1 DARK \"Genex\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "genex" }, attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
