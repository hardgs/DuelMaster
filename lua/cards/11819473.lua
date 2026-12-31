-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11819473, "Arcana Reading", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Toss a coin and apply this effect. If \"Light Barrier\" is in your Field Zone, you can choose the effect instead.\n\u{25cf} Heads: Add 1 card from your Deck to your hand that has a coin tossing effect, except \"Arcana Reading\".\n\u{25cf} Tails: Your opponent adds 1 card from their Deck to their hand.\nYou can banish th",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
