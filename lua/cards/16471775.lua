-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16471775, "Ursarctic Departure", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Discard 1 card; add 2 \"Ursarctic\" monsters from your Deck to your hand. If you would Tribute a monster(s) to activate an \"Ursarctic\" monster's effect, except the turn this card was sent to the GY, you can banish this card from your GY instead.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ursarctic" }, kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "ursarctic" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
