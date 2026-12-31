-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3496543, "Sinful Spoils of the White Forest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Fiend, Illusion, or Spellcaster monster: Activate 1 of these effects; \u{25cf} Special Summon 1 Fiend, Illusion, or Spellcaster monster from your hand.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Fiend", kind = "monster" } }, g) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your ha" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY to activate a monster effect: You can Set this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
