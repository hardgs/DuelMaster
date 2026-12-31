-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48032131, "D - Tactics", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Standby Phase: You can have all \"HERO\" monsters you control gain 400 ATK (even if this card leaves the field). If a Level 8 or higher \"Destiny HERO\" monster(s) or a \"Destiny End Dragoon\" is Special Summoned to your field (except during the Damage Step): You can banish 1 card from your opp",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "hero" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in the Spell & Trap Zone is destroyed by card effect: You can add 1 \"Destiny HERO\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
