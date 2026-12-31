-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27813661, "Sky Iris", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot target \"Magician\", \"Performapal\", or \"Odd-Eyes\" cards in your Pendulum Zones with card effects. You can target 1 other face-up card you control; destroy it, and if you do, add 1 \"Odd-Eyes\" card from your Deck to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "magician", "performapal", "odd-eyes" }, faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "odd-eyes" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
