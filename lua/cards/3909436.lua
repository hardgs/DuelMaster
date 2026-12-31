-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3909436, "Vendread Battlelord", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"Vendread\" card from your GY and declare 1 type of card (Monster, Spell, or Trap); for the rest of this turn, your opponent cannot activate cards or effects of that type.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "vendread" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Ritual Summoned card is sent to the GY: You can add 1 Ritual Monster from your Deck to your hand, and if you do, send 1 \"Vendread\" monster from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "vendread" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
