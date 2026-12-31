-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34830502, "Ultimate Insect LV5", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card was Special Summoned by the effect of \"Ultimate Insect LV3\", while it remains on the field all of your opponent's monsters lose 500 ATK.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "ultimate insect lv3" }, race = "Insect", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase, by sending this face-up card to the Graveyard, Special Summon 1 \"Ultimate Insect LV7\" from your hand or Deck.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "ultimate insect lv7" }, race = "Insect", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
