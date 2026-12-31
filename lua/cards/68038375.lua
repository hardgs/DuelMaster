-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68038375, "Ninjitsu Art of Dancing Leaves", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Activate this card by targeting 1 \"Ninja\" monster or 1 face-down Defense Position monster on the field; Tribute it, and if you do, Special Summon 1 \"Ninja\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ninja" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 2,
    event = "left_field",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When this card leaves the field, send that monster to the GY. You can target 1 \"Ninjitsu Art\" Continuous Spell/Trap in your Spell & Trap Zone; return it to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { names = { "ninjitsu art" }, kind = "spelltrap", isContinuous = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
