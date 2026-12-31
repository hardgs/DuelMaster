-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58143766, "Volcanic Emission", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Volcanic Emission\" once per turn); \u{25cf} Take 1 \"Volcanic\" monster from your Deck, and either add it to your hand or Special Summon it, ignoring its Summoning conditions, but return it to the hand during the End Phase.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 Pyro monster on the field; inflict damage to your opponent equal to tha" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
