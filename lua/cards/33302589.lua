-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33302589, "Constellar Castor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned: You can Special Summon 1 \"Constellar\" monster from your Deck, except \"Constellar Castor\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except LIGHT and DARK monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn, when your opponent activates a Spell Card or effect (Quick Effect" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
        kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
