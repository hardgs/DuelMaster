-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39931513, "Tenpai Dragon Paidra", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add to your hand or Set 1 \"Sangen\" Spell/Trap from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sangen" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
