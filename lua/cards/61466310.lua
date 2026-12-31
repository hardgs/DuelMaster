-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61466310, "Return of the Monarchs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You cannot Special Summon monsters from the Extra Deck. When you Tribute Summon a monster: You can activate 1 of these effects; \u{25cf} Add, from your Deck to your hand, 1 monster with 2400 ATK and 1000 DEF with a different name from that Tribute Summoned monster.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add, from your Deck to your hand, 1 monster with 2800 ATK and 1000 DEF with a di" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
