-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19801646, "The Legendary Fisherman II", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this face-up card is destroyed by battle, or leaves the field because of an opponent's card effect while its owner controls it: You can add 1 Level 7 WATER monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
