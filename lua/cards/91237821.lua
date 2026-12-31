-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91237821, "Clown Crew Fiends", function(c)
  c:continuous{
    range = { "monster" },
    description = "Tribute Summoned monsters you control gain 1000 ATK.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed: You can activate 1 of these effects (but you can only use each effect of \"Clown Crew Fiends\" once per turn); \u{25cf} Return all Xyz Monsters from the field and the GYs to the Extra Deck.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 \"Clown Crew\" Spell from your Deck." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "clown crew" }, kind = "spell" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
