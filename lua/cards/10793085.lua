-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10793085, "Tri-Brigade Roar", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Link Monster: Send 1 \"Tri-Brigade\" card from your Deck or Extra Deck to the GY, then target 1 Effect Monster on the field; apply the following effect based on the type of card sent to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Change the targeted monster's ATK to 0 until the end of this turn.", "Spell: Negate that monster's effects until the end of this turn.", "Trap: Return that monster to the hand." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
