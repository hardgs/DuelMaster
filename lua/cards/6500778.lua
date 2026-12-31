-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6500778, "Chaos Distill", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is face-up on the field, any card sent to your GY is banished instead. You can activate 1 of these effects; \u{25cf} Add 1 \"Macro Cosmos\", or 1 card that mentions it, from your Deck to your hand, except \"Chaos Distill\".",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If \"Macro Cosmos\" is on the field: Banish this face-up card from the Spell & Tra" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
