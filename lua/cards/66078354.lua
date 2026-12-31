-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66078354, "Magicore Warrior of the Relics", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control an \"Adventurer Token\": You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if your monster that mentions \"Adventurer Token\" battled: You can Set 1 Trap that mentions \"Adventurer Token\" directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "adventurer token" }, kind = "trap", isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
