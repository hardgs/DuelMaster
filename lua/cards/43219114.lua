-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43219114, "Majesty of the White Dragons", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Show up to 3 of the \"Blue-Eyes White Dragon\" in your hand, face-up Monster Zone, and/or GY, then destroy an equal number of cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; Ritual Summon 1 Ritual Monster from your hand, by Tributing \"Blue-Eyes White Dragon(s)\" from your hand or field whose total Levels equal its Level.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { names = { "blue-eyes white dragon(s)" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
