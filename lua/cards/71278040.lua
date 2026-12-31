-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71278040, "Parallel eXceed", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned by the effect of \"Parallel eXceed\", its Level becomes 4 and its original ATK/DEF become halved.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you Link Summon: You can Special Summon this card from your hand to your zone", "If this card is Normal or Special Summoned: You can Special Summon 1 \"Parallel e" }, "Choose an effect")
      if opt == 1 then
        if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "parallel exceed" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
