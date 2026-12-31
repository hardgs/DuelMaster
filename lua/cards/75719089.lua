-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75719089, "Glory of the Noble Knights", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Noble Knight\" monster you control; equip it with 1 Equip Spell from your Deck that can equip to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "noble knight" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
