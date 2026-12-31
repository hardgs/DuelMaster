-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96345188, "Raidraptor - Mimicry Lanius", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was Normal or Special Summoned this turn: You can increase the Levels of all \"Raidraptor\" monsters you currently control by 1.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if this card is in the Graveyard because it was sent there this turn: You can banish this card; add 1 \"Raidraptor\" card from your Deck to your hand, except \"Raidraptor - Mimicry Lanius\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "raidraptor" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
