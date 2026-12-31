-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95937545, "Golden Allure Queen", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    description = "If this card is Link Summoned: You can Special Summon 1 \"Allure Queen\" monster from your Deck or GY, and if you do, this card gains 1500 ATK until the end of the next turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "allure queen" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect (Quick Effect): You can destroy 1 card on the field, also \"Allure Queen\" monsters you control cannot be destroyed by card effects this turn.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "allure queen" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "allure queen" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
