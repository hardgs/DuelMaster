-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45065541, "Mannadium Abscission", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 monster you control; destroy it, and if you do, add 1 \"Peaceful Planet Calarium\" from your Deck to your hand, or, if you control \"Peaceful Planet Calarium\", you can add 1 \"Mannadium\" Spell/Trap instead, except \"Mannadium Abscission\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "peaceful planet calarium" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Special Summon 1 \"Visas Starfrost\" or 1 monster with 1500 ATK/2100 DEF from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "visas starfrost" }, kind = "monster", atk = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
