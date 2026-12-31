-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29711214, "Marincess Overflow", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target Spells/Traps on the field up to the number of \"Marincess\" Link Monsters you control; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { names = { "marincess" }, kind = "spelltrap", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "You can banish this card from your GY; send 1 Link-3 or higher \"Marincess\" Link Monster Card you control to the GY, then you can Special Summon 1 WATER Cyberse Ritual Monster from your hand or GY (this is treated as a Ritual Summon). If you control a Link-3 or higher \"Marincess\" Link Monster, you ca",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "marincess" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Cyberse", attribute = "WATER", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
