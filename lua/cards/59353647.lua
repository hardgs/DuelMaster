-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59353647, "Amazoness Pet Liger King", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent's monsters cannot attack any monsters, except this one.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Amazoness\" card you control and 1 \"Amazoness\" Warrior monster in your GY; destroy that card on the field, and if you do, Special Summon that other monster from the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "amazoness" }, race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
