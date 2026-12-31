-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57135971, "Red-Eyes Fang with Chain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Red-Eyes\" monster you control; equip this card to it. It can make up to 2 attacks on monsters during each Battle Phase. You can send this Equip Card to the GY, then target 1 Effect Monster on the field; equip that target to the monster this card was equipped to, and if you do, while a mons",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "red-eyes" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
