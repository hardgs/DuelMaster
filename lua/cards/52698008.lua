-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52698008, "Cyberse Wicckid", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cyberse monsters this card points to cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ race = "Cyberse", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Special Summoned to a zone(s) this card points to while you control this monster (except during the Damage Step): You can banish 1 Cyberse monster from your GY; add 1 Cyberse Tuner from your Deck to your hand.",
    condition = function(g) return true end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Cyberse", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Cyberse", isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
