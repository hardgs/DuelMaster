-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44857722, "Full Moon Mirror", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time a monster(s) is destroyed by battle or effect, place 1 Full Moon Counter on this card for each. You can remove Full Moon Counters from this card, then activate 1 of these effects; \u{25cf} 1: Special Summon 1 Level 6 or lower monster (Fiend or Fairy) from your hand or GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "3: Add 1 Level 10 DARK monster from your Deck to your hand.", "5: Special Summon 1 Level 10 monster from your hand or GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DARK", kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
