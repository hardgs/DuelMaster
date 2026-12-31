-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24672129, "Aroma Strategy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can declare 1 card name; reveal the top card of your Deck, and if it is the declared card, you can apply this effect based on its card type. If it is not, destroy this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Special Summon it.", "Spell/Trap: Set it." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    description = "If this card is destroyed by card effect: You can Special Summon 1 \"Harpie\" monster from your Deck or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "harpie" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
