-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65305978, "Fire King Sanctuary", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a card in your Field Zone would be destroyed by card effect, you can destroy 1 FIRE monster in your hand or face-up field instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "FIRE", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent Special Summons a monster(s), you can: Immediately after this effect resolves, Xyz Summon 1 FIRE Xyz Monster using only \"Fire King\" monsters you control.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "fire king" }, attribute = "FIRE", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
