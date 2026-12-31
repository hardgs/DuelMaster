-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41773061, "Voici la Carte (Today's Menu)", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 2 \"Nouvelles\" monsters with different names from your Deck, your opponent chooses 1 for you to add to your hand, and you shuffle the other into your Deck, then you can add 1 of these cards from your Deck or GY to your hand based on the Monster Type added to your hand by this effect.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = {}, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
