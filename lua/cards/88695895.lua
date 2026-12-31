-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88695895, "Guilt of the Sinful Spoils", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Special Summons a monster(s) from the Deck or Extra Deck and you control a \"Diabellstar\" Monster Card (except during the Damage Step): Target 1 monster your opponent controls; shuffle it into the Deck. During the Damage Step, when your \"Diabellstar\" monster battles an opponent's mon",
    condition = function(g) return (g.event.player ~= g.player) and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "diabellstar" }, kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
    end,
  }
end)
