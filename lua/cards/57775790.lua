-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57775790, "Fabled Realm's Revival", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can Set 1 \"Fabled\" Spell/Trap from your Deck, except \"Fabled Realm's Revival\". Your opponent cannot activate cards or effects when you Synchro Summon a \"Fabled\" Synchro Monster.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fabled" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { names = { "fabled" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 \"Fabled\" card, then activate 1 of these effects; \u{25cf} Draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "fabled" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Fabled\" monster from your GY or banishment." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { names = { "fabled" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
