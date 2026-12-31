-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15471265, "Berserker Crush", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish 1 monster from your GY, then target 1 \"Winged Kuriboh\" you control; that target's ATK/DEF become equal to the ATK/DEF of the monster that was banished, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "winged kuriboh" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
