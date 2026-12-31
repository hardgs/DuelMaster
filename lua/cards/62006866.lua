-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62006866, "Zubababa Knight", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can activate 1 of these effects; \u{25cf} Add 1 \"Zubaba\" monster from your Deck to your hand, except \"Zubababa Knight\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy 1 Level 4 or lower Defense Position monster your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } } })
      end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is detached from an Xyz Monster to activate that monster's effect: You can add 1 \"Gagaga\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gagaga" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
