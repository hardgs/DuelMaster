-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16780318, "Super All In!", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Return 1 Synchro Monster you control to the Extra Deck, and if you do, Special Summon 4 \"Flower Cardian\" monsters from your GY, then, draw 1 card and show it, then, if it is a \"Flower Cardian\" monster, you can Special Summon it, ignoring its Summoning conditions. Otherwise, destroy as many monsters ",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "flower cardian" }, kind = "monster" }, n = { min = 4, max = 4 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "During the End Phase, if this card is in the GY because it was sent there by the effect of a \"Flower Cardian\" monster this turn while in your possession: You can add 1 Spell/Trap from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
