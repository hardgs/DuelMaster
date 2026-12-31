-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72498838, "Rilliona, the Magistus of Verre", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can activate 1 of these effects; \u{25cf} Add 1 \"Magistus\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Return 1 of your banished Level 4 or lower Spellcaster monsters to your GY. You " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
