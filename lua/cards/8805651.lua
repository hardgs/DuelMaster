-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8805651, "Megalith Phuloch", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You cannot activate the following effects of \"Megalith Phuloch\" in the same Chain.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Ritual Summoned: You can add 1 \"Megalith\" card from your GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "megalith" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can activate this effect; Ritual Summon 1 \"Megalith\" Ritual Monster from your GY, except \"Megalith Phuloch\", by Tributing monsters from your hand or field, including this card on your field, whose total Levels equal or exceed its Level.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "megalith" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
