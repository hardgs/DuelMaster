-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65861210, "Fallen Paradise of the Sacred Beasts", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Up to thrice per turn, during your Main Phase: You can send 3 other cards of the same type (Monster, Spell, or Trap) from your hand and/or face-up field to the GY, then you can Special Summon 1 \"Sacred Beast\" monster from your hand, Deck, GY, or banishment, and if you do, it is unaffected by your op",
    condition = function(g) return (g.isMyTurn and g.isMainPhase) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "sacred beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
