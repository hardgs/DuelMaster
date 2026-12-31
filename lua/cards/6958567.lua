-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6958567, "Witchcrafter Celebration", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Activate 1 of these effects; \u{25cf} Destroy 1 \"Witchcrafter\" monster you control and 1 card your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 \"Witchcrafter\" Fusion Monster from your Extra Deck, by shuffling" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "witchcrafter" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave" }, filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your End Phase, if this card is in your GY and you control a \"Witchcrafter\" monster: You can add this card to your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
