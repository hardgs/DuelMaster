-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35622739, "Gem-Knight Quartz", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls a monster: You can discard this card; Set 1 \"Fusion\" Continuous Spell directly from your Deck, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except \"Gem-Knight\" monsters.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fusion" }, kind = "spell", isFusion = true, isContinuous = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is used as material for a Fusion Summon, and sent to the GY or banished: You can add 1 \"Gem-Knight\" monster from your GY to your hand, except \"Gem-Knight Quartz\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "gem-knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
