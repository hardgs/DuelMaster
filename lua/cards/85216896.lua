-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85216896, "Zefra Metaltron", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) this card points to that was Special Summoned from the Extra Deck is destroyed by battle or an opponent's card effect: Add 1 monster from your GY or 1 face-up Pendulum Monster from your Extra Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 monster on each player's field that was Special Summoned from the Extra Deck, except this card; banish both until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = { "extra", "deck" }, who = "both", filter = { kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
