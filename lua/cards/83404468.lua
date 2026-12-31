-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83404468, "The Toil of the Normal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply these effects in sequence, based on the number of Normal Monsters with different names in your GY (skip over any that do not apply).",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: This turn, Normal Monsters you control gain 800 ATK.", "2+: Negate the effects of 1 Effect Monster on the field, until the end of this t", "3+: This turn, Normal Monsters you control cannot be destroyed by card effects.", "4+: Shuffle 1 Effect Monster on the field into the Deck.", "5+: Add 1 \"The Toil of the Normal\" from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, atk = 800, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      end
      if opt == 4 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
      if opt == 5 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "the toil of the normal" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
