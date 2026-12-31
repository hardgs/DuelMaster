-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21113684, "Supreme Arcanite Magician", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    mandatory = true,
    description = "When this card is Fusion Summoned, place 2 Spell Counters on it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 2, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each Spell Counter on it.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can remove 1 Spell Counter from your side of the field to activate 1 of the following effects: \u{25cf} Select 1 card on the field, and destroy it.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
