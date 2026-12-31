-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28806532, "The Weather Painter Cloud", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If another face-up \"The Weather\" card you control is sent to the GY: You can target up to 2 \"The Weather\" Spells/Traps in your GY; place them face-up in your Spell & Trap Zone.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "me", filter = { names = { "the weather" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Standby Phase of the turn after this card was banished from the field to activate a \"The Weather\" card's effect: You can Special Summon this banished card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
