-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91597389, "Roll Out!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Union monster in your Graveyard; equip that target to a monster you control that would be an appropriate target for that Union monster's effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
