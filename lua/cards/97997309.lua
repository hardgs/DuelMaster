-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97997309, "Spellbook of Fate", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Spellcaster-Type monster: You can banish up to 3 \"Spellbook\" Spell Cards from your Graveyard; apply this effect, depending on the number of Spell Cards banished for this card's activation.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "spellbook" }, kind = "spell" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Return 1 Set Spell/Trap Card on the field to the hand.", "2: Change 1 monster on the field to face-down Defense Position or face-up Attack", "3: Banish 1 card your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "facedown" })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
