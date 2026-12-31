-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4841383, "Ragnaraika Bloom", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Insect, Plant, and Reptile monsters on the field gain 300 ATK/DEF, also all other monsters on the field lose 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ race = "Insect", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can activate 1 of these effects; \u{25cf} Add 1 \"Ragnaraika\" monster from your Deck to your hand, then discard 1 card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 of your \"Ragnaraika\" monsters from your hand, GY, or banishment" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "ragnaraika" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      end
    end,
  }
end)
