-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79400597, "Evil Eye Repose", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When you activate this card: You can banish 1 \"Evil Eye\" card from your GY; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "evil eye" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "after damage calculation, if your \"Evil Eye\" monster equipped with \"Evil Eye of Selene\" attacked an opponent's monster: You can banish that opponent's monster.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in the Spell & Trap Zone is destroyed by card effect: You can target up to 3 of your banished \"Evil Eye\" cards; return them to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "banished", who = "me", filter = { names = { "evil eye" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
