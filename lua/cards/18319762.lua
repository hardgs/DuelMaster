-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18319762, "Revealer of the Ice Barrier", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can discard 1 card; Special Summon 1 \"Ice Barrier\" Tuner from your Deck, also you cannot Special Summon monsters for the rest of this turn, except WATER monsters.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ice barrier" }, kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "If you would discard, or send a card(s) from your hand to the GY, to activate an \"Ice Barrier\" monster's effect, you can banish this card from your GY instead of 1 of those cards.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
