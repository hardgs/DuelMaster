-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32354768, "Oracle of Zefra", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Add 1 \"Zefra\" monster from your Deck to your hand. When you Ritual Summon using a \"Zefra\" monster, or Special Summon using a \"Zefra\" monster as Material, you can activate these effects depending on the monster Summoned, once per turn per effect: \u{25cf} Ritual: Shuffle 1 monst",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion: Special Summon 1 monster from your hand.", "Synchro: Choose 1 monster from your Deck and place it on top of your Deck.", "Xyz: Draw 1 card, then discard 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      end
      if opt == 3 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
    end,
  }
end)
