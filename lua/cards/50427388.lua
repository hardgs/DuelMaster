-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50427388, "That Wacky Magic!", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Banish all Spell Cards from your Graveyard; destroy all face-up monsters your opponent controls with DEF less than or equal to the number of Spell Cards you banished x 300.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { kind = "spell" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spell", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
