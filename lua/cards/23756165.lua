-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23756165, "Allure Queen LV5", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if this card was Special Summoned by the effect of \"Allure Queen LV3\", you can select 1 Level 5 or lower monster on your opponent's side of the field and equip it to this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, by sending this card to the Graveyard while it's equipped due to its effect, Special Summon 1 \"Allure Queen LV7\" from your hand or Deck.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "allure queen lv7" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
