-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43748308, "Brotherhood of the Fire Fist - Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you activate a \"Fire Formation\" Spell/Trap Card (except during the Damage Step): You can Set 1 \"Fire Formation\" Trap directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 2 face-up \"Fire Formation\" Spells/Traps you control to the GY, then target 1 \"Fire Fist\" monster in your GY, except \"Brotherhood of the Fire Fist - Dragon\"; Special Summon that target.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 2, filter = { names = { "fire formation" }, kind = "spelltrap", faceUp = true } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "fire fist", "brotherhood of the fire fist - dragon" }, race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
