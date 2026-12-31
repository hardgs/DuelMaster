-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49191560, "Charioteer of Prophecy", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 \"Spellbook\" Spell Card to target 1 Spellcaster-Type monster in your Graveyard; add that target to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "spellbook" }, kind = "spell" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Spellcaster", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
