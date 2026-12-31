-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31531914, "Unchained Oni of Shyma", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal Summoned: You can Special Summon 1 Level 4 or lower \"Unchained\" monster from your Deck, except \"Unchained Oni of Shyma\", then destroy 1 card you control, also you cannot Special Summon for the rest of this turn, except Fiend monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "unchained" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card on the field is destroyed by card effect, except \"Unchained Oni of Shyma\", or by battle: You can Special Summon 1 \"Unchained\" monster from your hand or Deck, except \"Unchained Oni of Shyma\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "unchained" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
