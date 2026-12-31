-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19324993, "Xtra HERO Infernal Devicer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can reveal 1 \"HERO\" Fusion Monster in your Extra Deck, and if you do, add up to 2 of the Fusion Materials listed on that card, with different names, from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { isFusion = true }, n = { min = 1, max = 2 } }, reveal = true })
    end,
  }
end)
