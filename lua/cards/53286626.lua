-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53286626, "Sunvine Sowing", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Sunseed\" monster from your Deck, and if you do, take 1000 damage. If you control no \"Sunavalon\" Link Monsters, you can only Special Summon \"Sunseed Genius Loci\" with this effect. For the rest of this turn after this card resolves, you cannot Special Summon monsters from the Extra D",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sunseed" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
