-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8437145, "Void Seer", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 1 \"Infernoid\" monster you control; that target is unaffected by the opponent's card effects this turn. If an \"Infernoid\" monster(s) you control would be destroyed by a card effect, you can banish this card from your Graveyard instead of destroying 1 of those monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "infernoid" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
