-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89264428, "Ursarctic Big Dipper", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your \"Ursarctic\" monster would Tribute a monster(s) to activate its effect, you can banish 1 Level 7 or higher \"Ursarctic\" monster from your GY instead. Each time a monster(s) is Special Summoned, place 1 counter on this card.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "ursarctic" }, kind = "monster", levelMin = 7 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster(s) is Special Summoned and an \"Ursarctic\" Synchro Monster is on the field (except during the Damage Step): You can remove all counters from this card (min. 7), then target 1 monster your opponent controls; take control of it.",
    condition = function(g) return true end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
