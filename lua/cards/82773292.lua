-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82773292, "Indulged Darklord", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can take 2 \"Darklord\" monsters from your hand or Deck with different Levels, except \"Indulged Darklord\", Special Summon 1 of them to your opponent's field in Defense Position and add the other to your hand, also you cannot activate monster effects for ",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local pick = kit.pick(g, { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, "Choose a monster to Special Summon")
      for i, h in ipairs(pick) do
        if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "defense" }) end
      end
    end,
  }
end)
