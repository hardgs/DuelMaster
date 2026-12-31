-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66727115, "Bujinfidel", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Beast-Warrior-Type \"Bujin\" monster, then target 1 \"Bujin\" monster with a different name in your Graveyard; Special Summon that target.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "bujin" }, race = "Beast-Warrior", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "bujin" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
