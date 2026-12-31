-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23442438, "Synchro Chase", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot activate cards or effects in response to the effect activations of your Synchro Monsters with \"Warrior\", \"Synchron\", or \"Stardust\" in their original names. If you Synchro Summon a \"Warrior\", \"Synchron\", or \"Stardust\" Synchro Monster: You can target 1 monster in your GY used as i",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
