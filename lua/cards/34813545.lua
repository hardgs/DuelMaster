-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34813545, "Naturia Blessing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate 1 of these effects; \u{25cf} Special Summon 1 \"Naturia\" monster from your hand or GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Immediately after this effect resolves, Synchro Summon 1 Synchro Monster, using ", "Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters you control " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
