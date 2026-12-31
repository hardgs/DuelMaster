-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70843274, "Psychic Processor", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card you control; Special Summon up to 2 Machine, Psychic, and/or Cyberse monsters from your hand, and they can attack directly this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Machine", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
