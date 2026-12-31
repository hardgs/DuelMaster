-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75304793, "Symph Amplifire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time an effect of a \"Symphonic Warrior\" card is activated, place 1 Symphonic Counter on this card when that effect resolves. All \"Symphonic Warrior\" monsters on the field gain 100 ATK for each Symphonic Counter on this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "5 Counters: Inflict 300 damage to your opponent for each \"Symphonic Warrior\" car", "7 Counters: Banish cards your opponent controls and/or in their Graveyard, up to" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 300, who = "opponent" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
