-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22555834, "Stairway to a Fabled Realm", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can send 1 \"Fabled\" monster from your Deck to the GY. You can target 1 \"Fabled\" monster in your GY; discard 2 cards, and if you do, add that monster to your hand. If your \"Fabled\" monster attacks an opponent's monster and you have less cards in your hand than your op",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "fabled" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "fabled" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 2, filter = {} })
    end,
  }
end)
