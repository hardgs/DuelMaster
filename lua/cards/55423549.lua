-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55423549, "Leo Wizard the Dark Fiend", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Damage Step, if this card battles a LIGHT monster: You can destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect: You can add 1 monster with 1350 ATK from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atk = 1350 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
