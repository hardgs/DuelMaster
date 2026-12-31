-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77765207, "Emblema Oath", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} Place 1 \"Centur-Ion\" monster from your Deck in your Spell & Trap Zone as a face-up Continuous Trap. For the rest of this turn, while you control that card, or any card with that same original name, you cannot Special Summon from the Extra Deck, except \"Centur-Ion\" mons",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 \"Centur-Ion\" Spell/Trap directly from your Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "centur-ion" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
