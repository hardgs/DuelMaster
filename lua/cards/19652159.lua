-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19652159, "Light and Darkness Dragonlord", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain, if a Spell/Trap Card, or monster effect, is activated (Quick Effect): This card loses exactly 1000 ATK/DEF, and if it does, negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can target 1 Dragon monster in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
