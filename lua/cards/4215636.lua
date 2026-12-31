-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4215636, "Shrine of Mist Valley", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a WIND monster(s) is destroyed by a card effect and sent to your Graveyard (except during the Damage Step): You can Special Summon 1 Level 3 or lower WIND monster from your hand or Deck. Its effects are negated.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { attribute = "WIND", kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
