-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48768179, "Dark Scorpion - Gorg the Strong", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts Battle Damage to your opponent, you can activate 1 of these effects: \u{25cf} Target 1 monster your opponent controls; return that target to the top of the Deck.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send the top card of their Deck to the Graveyard." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
