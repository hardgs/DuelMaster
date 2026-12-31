-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97453744, "Heroic Champion - Claivesolish", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can pay LP so that you only have 500 left; at the start of the Battle Phase this turn, double the ATK of 1 monster you control.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 2, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When an attack is declared involving your opponent's monster: You can detach 1 material from this card, then target 1 face-up monster your opponent controls; this card gains ATK equal to that monster's ATK until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
