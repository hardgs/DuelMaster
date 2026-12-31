-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91501248, "Pot of The Forbidden", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: You can activate 1 of these effects; \u{25cf} Draw 2 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Return all Spell and Trap Cards on the field to the hand.", "Destroy all monsters your opponent controls.", "Look at your opponent's hand, also shuffle 1 card from their hand into the Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
    end,
  }
end)
