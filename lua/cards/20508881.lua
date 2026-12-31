-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20508881, "Radiant Typhoon Vision", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by the effect of \"Mystical Space Typhoon\": You can Set this card. Activate 1 of these effects (but you can only use each of these effects of \"Radiant Typhoon Vision\" once per turn); \u{25cf} Draw 2 cards, then if you have a \"Radiant Typhoon\" card or a Quick-Play Spell in your hand",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Mystical Space Typhoon\" from your Deck or GY to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "mystical space typhoon" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
