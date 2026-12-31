-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41510920, "Stellarnova Alpha", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated: Send 1 face-up \"tellarknight\" monster you control to the Graveyard; negate the activation, and if you do, destroy that card, then draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "tellarknight" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
