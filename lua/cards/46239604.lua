-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46239604, "Dupe Frog", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card is sent from the field to the Graveyard: You can add 1 \"Frog\" monster from your Deck or Graveyard to your hand, except \"Dupe Frog\".",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "frog" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
