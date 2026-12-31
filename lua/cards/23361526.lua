-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23361526, "Hi-Speedroid Cork Shooter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can activate 1 of these effects; \u{25cf} Add 1 \"Speedroid\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If all materials that were used for the Synchro Summon of this card were \"Speedr" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
