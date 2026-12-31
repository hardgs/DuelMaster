-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56863746, "Drytron Meteonis DA Draconids", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "Twice per turn, when your opponent activates a monster effect (Quick Effect): You can banish \"Drytron\" monsters (min. 1) from your GY whose total ATK equal or exceed the original ATK of that monster; negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If this Ritual Summoned card in its owner's control is destroyed by an opponent's card: You can Special Summon 1 Ritual Monster with 4000 ATK from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", atk = 4000, isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
