-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76136345, "Revolving Switchyard", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If a Level 10 EARTH Machine monster(s) is Normal or Special Summoned to your field (except during the Damage Step): You can activate this effect; your opponent takes no battle damage for the rest of this turn (even if this card leaves the field), also you Special Summon 1 Level 4 EARTH Machine monst",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "EARTH", kind = "monster", level = 4, atkMin = 1800 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "EARTH", kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
