-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29649320, "Mirror Force Launcher", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can discard 1 monster; add 1 \"Mirror Force\" from your Deck or GY to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "mirror force" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If this Set card is destroyed by your opponent's card effect and sent to your GY: You can Set this card from your GY and 1 \"Mirror Force\" from your hand, Deck, or GY. They can be activated this turn.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
