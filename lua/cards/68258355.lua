-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68258355, "ZS - Armed Sage", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If the only monster you control is 1 Level 4 monster not named \"ZS - Armed Sage\", you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this card is Xyz Summoned: You can add 1 \"ZW -\" monster from your Deck to you" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "zw -" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
