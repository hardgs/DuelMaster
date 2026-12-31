-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31822037, "Purification Power Patron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned, and you have a \"Power Patron\" monster in your GY: You can add 1 \"Theorealize\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "theorealize" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
