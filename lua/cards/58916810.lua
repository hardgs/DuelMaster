-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58916810, "Crackle Blitzclique", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn, when your opponent activates a monster effect on the field (Quick Effect): You can reveal this card in your hand; destroy that monster, and if you do, Special Summon 1 Thunder monster from your hand, also for the rest of this turn, you cannot Special Summon Effect Monste",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Thunder", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If another card(s) is destroyed by card effect, while this card is in the Monster Zone (except during the Damage Step): You can send 1 \"Blitzclique\" Spell/Trap from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "blitzclique" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
