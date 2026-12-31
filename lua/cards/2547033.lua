-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2547033, "Altergeist Haunted Rock", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Send 1 \"Altergeist\" monster from your hand to the GY. When your opponent activates a Trap Card (except during the Damage Step): You can send 1 \"Altergeist\" monster from your hand to the GY; negate that effect, and if you do, destroy that card.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "altergeist" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
