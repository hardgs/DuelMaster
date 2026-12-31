-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33955120, "Rage Rose Witch", function(c)
  c:continuous{
    range = { "monster" },
    description = "Plant monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Plant", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can send up to 1 Plant monster each from your Deck and Extra Deck to the GY, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If a card(s) on the field is destroyed by card effect while this card is in your GY (except during the Damage Step): You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
