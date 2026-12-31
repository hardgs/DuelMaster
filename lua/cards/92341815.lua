-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92341815, "Starlit Papillon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Equip only to a monster you control. You can only control 1 \"Starlit Papillon\". Monsters your opponent controls lose 500 ATK for each monster you control with a different name that mentions \"Adventurer Token\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { names = { "starlit papillon" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = -500, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can target 1 \"Adventurer Token\" you control; equip this card to that target.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "adventurer token" }, isToken = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
