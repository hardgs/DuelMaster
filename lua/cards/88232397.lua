-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88232397, "Skilled Brown Magician", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves (max. 3).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can remove 1 Spell Counter from this card, then activate 1 of these effects; \u{25cf} This card gains 1500 ATK, and its Level is increased by 1.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Kuriboh\" monster or 1 \"Multiply\" from your Deck or GY to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "kuriboh", "multiply" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
