-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95281259, "The Warrior Returning Alive", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Warrior-Type monster in your Graveyard; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
