-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31044787, "Ferret Flames", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If the combined ATK of all face-up monsters your opponent controls is higher than your LP: Make your opponent shuffle monsters they control into the Deck (their choice), so that the combined ATK of the remaining monsters they control becomes less than or equal to your LP.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
