-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64961254, "Goddess Verdande's Guidance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: If all monsters you control are \"Valkyrie\" monsters (min. 1), you can add 1 \"Goddess Urd's Verdict\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "goddess urd's verdict" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can declare 1 type of card (Monster, Spell, or Trap); reveal the top card of your opponent's Deck and if it was the declared type, they Set it to their field. Otherwise, they add it to their hand.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
