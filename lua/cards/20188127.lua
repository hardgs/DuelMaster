-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20188127, "Fairy of the Spring", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Equip Spell Card in your Graveyard; add that target to your hand. That Equip Spell Card cannot be activated this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
