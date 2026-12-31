-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36006208, "Fire Lake of the Burning Abyss", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 2 face-up \"Burning Abyss\" monsters you control to the Graveyard, then target up to 3 cards on the field; destroy those targets.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 2, filter = { names = { "burning abyss" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
